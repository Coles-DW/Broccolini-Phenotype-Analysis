# Broccolini Phenotype Analysis
# Author: Donovin Coles
# Date: 2025
# Description: Analyze phenotype data (disease scores, biomass) across treatments

# ===============================
# Set working directory and read data
# ===============================
setwd("YOUR/WORKING/DIRECTORY")  # Replace with your local path

# Load datasets (replace with your own CSV files)
disease_data <- read.csv("disease_scores.csv")
biomass_data <- read.csv("biomass.csv")

head(disease_data)
str(disease_data)

# ===============================
# Load libraries
# ===============================
library(ggplot2)
theme_set(theme_classic())

library(dplyr)
library(Rmisc)
library(forcats)
library(tidyverse)
library(visreg)
library(car)
library(emmeans)
library(multcomp)
library(multcompView)
library(ggeffects)

# ===============================
# Data formatting
# ===============================
disease_data$treatment <- as.factor(disease_data$treatment)

# Summary statistics
disease_summary <- summarySE(disease_data, measurevar="score", groupvars=c("treatment"))
biomass_summary <- summarySE(biomass_data, measurevar="shoot_mass", groupvars=c("treatment"))

# ===============================
# Plot disease scores
# ===============================
plot_disease <- ggplot(disease_summary, aes(x=treatment, y=score)) +
  geom_bar(stat="identity") +
  scale_y_continuous(expand=c(0,0)) +
  geom_errorbar(aes(ymin=score, ymax=score+se), width=0.25) +
  theme_classic() +
  theme(axis.text.x = element_text(angle = 90, vjust = 0.5, hjust=1)) +
  labs(y="Disease Score", x="Treatment", title="Disease Score Across Treatments")

print(plot_disease)

# ===============================
# Statistical analysis
# ===============================
# Linear models
disease_lm <- lm(score ~ treatment, data=disease_data)
biomass_lm <- lm(shoot_mass ~ treatment, data=biomass_data)

# Summaries and ANOVA
summary(disease_lm)
summary(biomass_lm)
anova(disease_lm)
anova(biomass_lm)

# Estimated marginal means and pairwise comparisons
disease_emm <- emmeans(disease_lm, ~ treatment)
biomass_emm <- emmeans(biomass_lm, ~ treatment)

cld(disease_emm)
cld(biomass_emm)

pairs(disease_emm)
pairs(biomass_emm)

# Save workspace
save.image('phenotype_analysis.RData')
