library(shiny)
library(bslib)
library(dplyr)
library(ggplot2)
library(DT)
library(scales)
library(rpart)

# -----------------------------------------------------------------------------
# 1. LOADING AND PREPARING DATA
# -----------------------------------------------------------------------------
data_raw <- read.csv("tech_salaries_2026.csv", stringsAsFactors = FALSE)
company_sal <- read.csv("company_salary_summary.csv", stringsAsFactors = FALSE)
family_sal <- read.csv("role_family_salary_summary.csv", stringsAsFactors = FALSE)

