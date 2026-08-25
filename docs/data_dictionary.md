# Data dictionary

Source: CDC NHANES August 2021–August 2023 public-use files. The script retains only variables required for this educational analysis.

| Analysis variable | NHANES source | Description |
|---|---|---|
| `SEQN` | All files | Anonymous respondent sequence number used to join files |
| `age` | `RIDAGEYR` | Age in years at screening; ages 80+ are top-coded as 80 |
| `sex` | `RIAGENDR` | NHANES-released male/female demographic variable |
| `sleep_hours` | `SLD012` | Derived usual weekday/workday sleep duration, rounded to half-hours |
| `sleep_group` | Derived | Short (<7 h), recommended range (7–9 h), or long (>9 h) |
| `phq9_score` | `DPQ010`–`DPQ090` | Sum of nine valid item responses (0–27) |
| `WTMEC2YR` | Demographics | Two-year MEC examination weight |
| `SDMVSTRA` | Demographics | Masked variance stratum |
| `SDMVPSU` | Demographics | Masked primary sampling unit |

## Inclusion rules

The script retains adults aged 18 or older with:

- valid responses (0–3) on all nine PHQ-9 items;
- valid weekday sleep duration from 3 through 14 hours;
- complete age and sex;
- a positive MEC examination weight; and
- complete stratum and PSU identifiers.

## Coding notes

- PHQ-9 response codes 7 (refused) and 9 (do not know) are converted to missing.
- Sleep groups are used for descriptive visualization; the regression uses continuous sleep duration and a quadratic term.
- Sex terminology follows the variable released by NHANES and does not capture gender identity.
- The analytic CSV is generated locally and ignored by Git to avoid unnecessarily republishing respondent-level public microdata.

## Interpretation limitations

The design is cross-sectional. The PHQ-9 contains a sleep-disturbance item, so the outcome conceptually overlaps with the sleep predictor. The analysis is observational, sleep is self-reported, and the basic model does not adjust for all plausible confounders. The results must not be used for diagnosis or individual clinical decisions.
