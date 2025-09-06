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

Usage

Clone the repository:

git clone https://github.com/Coles-DW/Broccolini-Phenotype-Analysis.git


Update the working directory in phenotype_analysis.R to your local path.

Place your CSV files into the data/ folder.

Run the R script to generate plots, linear models, ANOVA, and pairwise comparisons.

Outputs

Bar plots of disease scores or biomass

Linear model summaries

ANOVA results

Estimated marginal means and pairwise comparisons

R workspace file phenotype_analysis.RData

License

This project is licensed under the MIT License.
