# Student Wellbeing: A Reproducible R Analysis

An ethical, beginner-friendly psychology data project exploring how sleep, study load, social support, and perceived stress relate to student wellbeing.

> **Portfolio status:** Work in progress. The current version uses simulated data only—no real participant information.

## Why this project

This project connects my interests in psychology, student wellbeing, mental health, and research methods with practical skills in R. It demonstrates a transparent workflow similar to the survey analysis I have completed with Qualtrics and SPSS.

## Research questions

1. Is perceived stress associated with lower wellbeing?
2. Do sleep and social support explain additional variation in wellbeing?
3. Does the stress–wellbeing association remain after accounting for study hours?

## Skills demonstrated

- Reproducible data simulation and cleaning in R
- Descriptive statistics and data visualization
- Pearson correlation and multiple linear regression
- APA-style reporting
- Responsible interpretation of non-causal, synthetic data
- Clear documentation and version control

## Repository structure

```text
.
├── README.md
├── analysis/
│   └── student_wellbeing_analysis.R
├── docs/
│   └── data_dictionary.md
└── outputs/                 # Created when the script runs
```

## Run the analysis

1. Install [R](https://www.r-project.org/) and optionally [RStudio](https://posit.co/download/rstudio-desktop/).
2. Open this repository as an R project or set the working directory to its root.
3. Run:

```r
source("analysis/student_wellbeing_analysis.R")
```

The script uses base R, sets a random seed, creates a synthetic dataset, prints descriptive and inferential results, and saves a figure and CSV outputs.

## Ethical note

The dataset is simulated for learning and portfolio demonstration. Results must not be treated as evidence about UBC students or any real population. A future study involving participants would require informed consent, appropriate ethics review, privacy protections, validated measures, and a preregistered analysis plan.

## Next steps

- Add missing-data checks and assumption diagnostics
- Create an R Markdown or Quarto report
- Compare R output with an equivalent SPSS workflow
- Add automated checks with GitHub Actions
- Adapt the workflow to an openly licensed real dataset

## Author

**Katyayani (Katya) Singh**  
B.A. Psychology major and Philosophy minor, University of British Columbia  
Interests: developmental and cognitive psychology, mental health, behavioural neuroscience, and student wellbeing
