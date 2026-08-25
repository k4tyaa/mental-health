# Sleep and depressive symptoms in U.S. adults
# CDC NHANES August 2021-August 2023
# Educational secondary analysis; not a clinical assessment.

required_packages <- c("haven", "dplyr", "ggplot2", "survey")
missing_packages <- required_packages[
  !vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)
]

if (length(missing_packages) > 0) {
  stop(
    "Install required packages first: install.packages(c(",
    paste(sprintf('"%s"', missing_packages), collapse = ", "),
    "))"
  )
}

library(haven)
library(dplyr)
library(ggplot2)
library(survey)

options(survey.lonely.psu = "adjust")
dir.create("outputs", showWarnings = FALSE)

cdc_base <- "https://wwwn.cdc.gov/Nchs/Data/Nhanes/Public/2021/DataFiles/"
file_urls <- c(
  depression = paste0(cdc_base, "DPQ_L.xpt"),
  sleep = paste0(cdc_base, "SLQ_L.xpt"),
  demographics = paste0(cdc_base, "DEMO_L.xpt")
)

message("Downloading official NHANES files from the CDC...")
dpq <- read_xpt(file_urls[["depression"]])
slq <- read_xpt(file_urls[["sleep"]])
demo <- read_xpt(file_urls[["demographics"]])

phq_items <- sprintf("DPQ%03d", seq(10, 90, by = 10))

analytic <- dpq %>%
  select(SEQN, all_of(phq_items)) %>%
  inner_join(slq %>% select(SEQN, SLD012), by = "SEQN") %>%
  inner_join(
    demo %>%
      select(SEQN, RIDAGEYR, RIAGENDR, WTMEC2YR, SDMVSTRA, SDMVPSU),
    by = "SEQN"
  ) %>%
  mutate(
    across(all_of(phq_items), ~ ifelse(.x %in% 0:3, .x, NA_real_)),
    phq9_score = rowSums(across(all_of(phq_items))),
    sleep_hours = ifelse(SLD012 >= 3 & SLD012 <= 14, SLD012, NA_real_),
    age = RIDAGEYR,
    sex = factor(
      RIAGENDR,
      levels = c(1, 2),
      labels = c("Male", "Female")
    ),
    sleep_group = case_when(
      sleep_hours < 7 ~ "Short (<7 h)",
      sleep_hours <= 9 ~ "Recommended range (7–9 h)",
      sleep_hours > 9 ~ "Long (>9 h)",
      TRUE ~ NA_character_
    ),
    sleep_group = factor(
      sleep_group,
      levels = c("Short (<7 h)", "Recommended range (7–9 h)", "Long (>9 h)")
    )
  ) %>%
  filter(
    age >= 18,
    if_all(all_of(phq_items), ~ !is.na(.x)),
    !is.na(sleep_hours),
    !is.na(sex),
    !is.na(WTMEC2YR),
    WTMEC2YR > 0,
    !is.na(SDMVSTRA),
    !is.na(SDMVPSU)
  ) %>%
  select(
    SEQN, age, sex, sleep_hours, sleep_group, phq9_score,
    WTMEC2YR, SDMVSTRA, SDMVPSU
  )

if (nrow(analytic) == 0) {
  stop("The analytic sample is empty. Check CDC file availability and variables.")
}

write.csv(
  analytic,
  "outputs/analytic_sample.csv",
  row.names = FALSE
)

nhanes_design <- svydesign(
  ids = ~SDMVPSU,
  strata = ~SDMVSTRA,
  weights = ~WTMEC2YR,
  nest = TRUE,
  data = analytic
)

group_means <- svyby(
  ~phq9_score,
  ~sleep_group,
  design = nhanes_design,
  FUN = svymean,
  na.rm = TRUE,
  vartype = c("se", "ci"),
  keep.names = FALSE
)

names(group_means)[names(group_means) == "phq9_score"] <- "weighted_mean"
write.csv(
  group_means,
  "outputs/weighted_group_summary.csv",
  row.names = FALSE
)
print(group_means)

model <- svyglm(
  phq9_score ~ sleep_hours + I(sleep_hours^2) + age + sex,
  design = nhanes_design
)
print(summary(model))

model_table <- data.frame(
  term = names(coef(model)),
  estimate = unname(coef(model)),
  standard_error = unname(sqrt(diag(vcov(model)))),
  row.names = NULL
)
model_table$conf_low <- model_table$estimate - 1.96 * model_table$standard_error
model_table$conf_high <- model_table$estimate + 1.96 * model_table$standard_error
write.csv(
  model_table,
  "outputs/model_coefficients.csv",
  row.names = FALSE
)

plot_data <- group_means %>%
  mutate(
    sleep_group = factor(
      sleep_group,
      levels = c(
        "Short (<7 h)",
        "Recommended range (7–9 h)",
        "Long (>9 h)"
      )
    )
  )

p <- ggplot(plot_data, aes(x = sleep_group, y = weighted_mean)) +
  geom_col(width = 0.65, fill = "#65558F") +
  geom_errorbar(
    aes(ymin = ci_l, ymax = ci_u),
    width = 0.15,
    linewidth = 0.7
  ) +
  labs(
    title = "Weighted PHQ-9 scores by weekday sleep duration",
    subtitle = "U.S. adults, NHANES August 2021–August 2023",
    x = "Usual weekday sleep",
    y = "Weighted mean PHQ-9 score",
    caption = "Error bars show 95% confidence intervals. Cross-sectional data."
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold"),
    axis.text.x = element_text(angle = 12, hjust = 1)
  )

ggsave(
  "outputs/sleep_phq9_weighted_means.png",
  plot = p,
  width = 8,
  height = 5,
  dpi = 300
)

cat(
  "\nInterpretation reminder: associations are cross-sectional and non-causal. ",
  "The PHQ-9 contains a sleep-disturbance item, and sleep duration is self-reported.\n",
  sep = ""
)
