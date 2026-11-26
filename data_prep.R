library(dplyr)

# -----------------------------------------------------------------------------
# 1. TECH SALARIES 2026
# -----------------------------------------------------------------------------

data_raw <- read.csv("tech_salaries_2026.csv", stringsAsFactors = FALSE)

cat("Number of rows before cleaning: ", nrow(data_raw), "\n")
cat("Number of columns before cleaning: ", ncol(data_raw), "\n")
