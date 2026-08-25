# Student Wellbeing Portfolio Project
# Simulated data only. No real participant information is used.

set.seed(421)
n <- 250

student_data <- data.frame(
  participant_id = sprintf("S%03d", seq_len(n)),
  sleep_hours = round(pmin(pmax(rnorm(n, 7.0, 1.1), 3.5), 10), 1),
  study_hours_week = round(pmin(pmax(rnorm(n, 18, 7), 2), 45), 1),
  social_support = round(pmin(pmax(rnorm(n, 5.2, 1.2), 1), 7), 1)
)

student_data$perceived_stress <- round(
  pmin(pmax(
    28 - 1.5 * student_data$sleep_hours -
      1.1 * student_data$social_support +
      0.12 * student_data$study_hours_week +
      rnorm(n, 0, 3.2),
    0
  ), 40),
  1
)

student_data$wellbeing <- round(
  pmin(pmax(
    30 + 2.0 * student_data$sleep_hours +
      2.2 * student_data$social_support -
      0.75 * student_data$perceived_stress +
      rnorm(n, 0, 4.5),
    0
  ), 70),
  1
)

dir.create("outputs", showWarnings = FALSE)

# Save the generated dataset so every column can be inspected.
write.csv(student_data, "outputs/synthetic_student_wellbeing.csv",
          row.names = FALSE)

analysis_vars <- c(
  "sleep_hours", "study_hours_week", "social_support",
  "perceived_stress", "wellbeing"
)

descriptives <- data.frame(
  variable = analysis_vars,
  mean = sapply(student_data[analysis_vars], mean),
  sd = sapply(student_data[analysis_vars], sd),
  min = sapply(student_data[analysis_vars], min),
  max = sapply(student_data[analysis_vars], max),
  row.names = NULL
)

write.csv(descriptives, "outputs/descriptive_statistics.csv",
          row.names = FALSE)
print(descriptives)

# Research question 1: zero-order association.
stress_wellbeing <- cor.test(
  student_data$perceived_stress,
  student_data$wellbeing,
  method = "pearson"
)
print(stress_wellbeing)

# Research questions 2 and 3: adjusted associations.
wellbeing_model <- lm(
  wellbeing ~ perceived_stress + sleep_hours +
    social_support + study_hours_week,
  data = student_data
)
print(summary(wellbeing_model))

# Assumption checks available in the console.
print(par(mfrow = c(2, 2)))
plot(wellbeing_model)
par(mfrow = c(1, 1))

# A publication-friendly base R figure.
png("outputs/stress_and_wellbeing.png",
    width = 1200, height = 800, res = 150)
plot(
  student_data$perceived_stress,
  student_data$wellbeing,
  pch = 19,
  col = rgb(88 / 255, 80 / 255, 141 / 255, 0.45),
  xlab = "Perceived stress (simulated score)",
  ylab = "Wellbeing (simulated score)",
  main = "Simulated association between stress and wellbeing"
)
abline(lm(wellbeing ~ perceived_stress, data = student_data),
       col = "#B33951", lwd = 3)
dev.off()

cat(
  "\nInterpretation reminder: these simulated associations are not evidence ",
  "about real students and do not support causal conclusions.\n",
  sep = ""
)
