# Broccolini Phenotype Analysis

This repository contains scripts and data for analyzing phenotype measurements in broccolini, including disease scores and biomass across experimental treatments.

## Repository Contents

- `phenotype_analysis.R` : R script performing data import, summary statistics, visualization, and statistical analysis.
- `phenotype_analysis.RData` : Saved workspace after analysis.
- `data/` : Folder to store CSV datasets (example names below):
  - `disease_scores.csv` : Disease score data
  - `biomass.csv` : Biomass measurements

## Requirements

- R >= 4.0
- R packages:
  - ggplot2, dplyr, Rmisc, forcats
  - tidyverse, visreg, car
  - emmeans, multcomp, multcompView
  - ggeffects

Install packages with:

```r
install.packages(c("ggplot2", "dplyr", "Rmisc", "forcats", "tidyverse", 
                   "visreg", "car", "emmeans", "multcomp", "multcompView", "ggeffects"))
