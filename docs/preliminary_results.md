# Preliminary results

## Analytic sample

The reproducibility check identified **5,377 adults** with complete PHQ-9 items, valid weekday sleep duration, sex, age, and positive MEC examination weights.

## Weighted descriptive findings

| Usual weekday sleep | Unweighted n | Weighted mean PHQ-9 |
|---|---:|---:|
| Short (<7 hours) | 1,096 | 4.94 |
| Recommended range (7–9 hours) | 3,692 | 3.52 |
| Long (>9 hours) | 589 | 5.44 |

The overall weighted mean PHQ-9 score was **4.00**, and weighted mean weekday sleep duration was **7.71 hours**.

![Weighted mean PHQ-9 scores by sleep group](../figures/weighted_phq9_by_sleep.svg)

## Interpretation

The descriptive pattern is U-shaped: adults reporting 7–9 hours of weekday sleep had a lower average depressive-symptom score than adults reporting either shorter or longer sleep. The long-sleep group had the highest weighted mean, followed by the short-sleep group.

This does **not** show that sleep duration caused differences in depressive symptoms. Depression can alter sleep, health conditions can influence both variables, and the PHQ-9 itself includes a sleep-disturbance item. The long-sleep group is also smaller than the other groups.

## Reproducibility note

These point estimates were independently reproduced from the three official CDC files using the inclusion and scoring rules in the R script. Formal inference should use the repository's survey-aware R workflow, which incorporates NHANES weights, masked strata, and primary sampling units. Confidence intervals and adjusted-model conclusions are intentionally not reported here until that workflow is run and reviewed.
