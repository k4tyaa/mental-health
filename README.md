# Sleep and Depressive Symptoms in U.S. Adults

A reproducible R portfolio project using the **CDC National Health and Nutrition Examination Survey (NHANES), August 2021–August 2023** to explore how usual weekday sleep duration relates to PHQ-9 depressive-symptom scores among adults.

> This is an educational secondary analysis—not a clinical assessment and not evidence that sleep causes depression.

## Research questions

1. How do weighted average PHQ-9 scores differ across short, recommended-range, and long weekday sleep groups?
2. Is the relationship between sleep duration and PHQ-9 score nonlinear?
3. Does that pattern remain after adjusting for age and sex?

## Why this project fits my goals

This project combines my interests in mental health, behavioural science, and psychology research with developing R skills. It demonstrates a workflow that complements my experience with Qualtrics and SPSS while adding public-data acquisition, survey weighting, reproducibility, and visualization.

## Data source

The script downloads three official NHANES transport files directly from the CDC:

- [Depression Screener (DPQ_L)](https://wwwn.cdc.gov/Nchs/Data/Nhanes/Public/2021/DataFiles/DPQ_L.htm)
- [Sleep Disorders Questionnaire (SLQ_L)](https://wwwn.cdc.gov/Nchs/Data/Nhanes/Public/2021/DataFiles/SLQ_L.htm)
- [Demographics and Sample Weights (DEMO_L)](https://wwwn.cdc.gov/Nchs/Data/Nhanes/Public/2021/DataFiles/DEMO_L.htm)

The files are joined using the anonymous respondent identifier `SEQN`. The analysis keeps adults with complete PHQ-9 items, weekday sleep duration, age, sex, survey weights, strata, and primary sampling unit variables.

## Preliminary finding

In a reproducibility check of 5,377 complete adult records, weighted mean PHQ-9 scores were **4.94** for short sleep, **3.52** for 7–9 hours, and **5.44** for long sleep. This U-shaped descriptive pattern is not causal. See the [preliminary results and interpretation](docs/preliminary_results.md).

![Weighted mean PHQ-9 scores by sleep group](figures/weighted_phq9_by_sleep.svg)

## Methods

- Calculates PHQ-9 total scores from the nine CDC items
- Categorizes weekday sleep as **short (<7 hours)**, **recommended range (7–9 hours)**, or **long (>9 hours)** for descriptive visualization
- Uses NHANES MEC examination weights and the masked survey design
- Estimates weighted means with 95% confidence intervals
- Fits a survey-weighted linear model with linear and quadratic sleep terms, age, and sex
- Exports a cleaned analytic dataset containing only required variables

## Repository structure

```text
.
├── README.md
├── analysis/
│   └── nhanes_sleep_depression.R
├── docs/
│   ├── data_dictionary.md
│   └── preliminary_results.md
├── figures/
│   └── weighted_phq9_by_sleep.svg
└── outputs/                 # Generated locally; ignored by Git
```

## Run the project

Install R and RStudio, then install the required packages once:

```r
install.packages(c("haven", "dplyr", "ggplot2", "survey"))
```

From the repository root, run:

```r
source("analysis/nhanes_sleep_depression.R")
```

The script downloads public data directly from the CDC and creates:

- `outputs/analytic_sample.csv`
- `outputs/weighted_group_summary.csv`
- `outputs/sleep_phq9_weighted_means.png`
- `outputs/model_coefficients.csv`

## Interpretation guardrails

NHANES is cross-sectional, so this analysis cannot establish direction or causation. Depression may affect sleep, sleep may affect mood, and both may reflect other variables. The PHQ-9 includes a sleep-disturbance item, which creates conceptual overlap with the predictor. Self-reported usual sleep duration is not an objective sleep measure. National estimates require correct weights and survey-design variables; unweighted output should not be described as nationally representative.

No restricted or directly identifying data are used. The self-harm item contributes to the standard total score but is never displayed at the individual level.

## Next steps

- Add household income and education as theoretically justified covariates
- Compare weekday and weekend sleep
- Produce an R Markdown/Quarto report with APA-style results
- Conduct sensitivity analyses for PHQ-9 scoring and missingness
- Add automated code checks

## Author

**Katyayani (Katya) Singh**  
B.A. Psychology major and Philosophy minor, University of British Columbia  
Interests: developmental and cognitive psychology, mental health, behavioural neuroscience, and student wellbeing
