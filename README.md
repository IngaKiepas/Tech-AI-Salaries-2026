# 📊 Tech & AI Compensation Analysis (2026) — Interactive R Shiny Dashboard

[![R](https://img.shields.io/badge/Language-R-276DC3?style=flat&logo=r&logoColor=white)](https://www.r-project.org/)
[![Shiny](https://img.shields.io/badge/Framework-Shiny-007BC2?style=flat&logo=rstudio&logoColor=white)](https://shiny.posit.co/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](https://opensource.org/licenses/MIT)

An end-to-end statistical analysis and interactive web application built in **R** and **Shiny** investigating global compensation structures in the technology and Artificial Intelligence sector in 2026.

🔗 **Live Interactive App:** [Launch Dashboard on shinyapps.io](https://your-username.shinyapps.io/tech-ai-salaries-2026/) *(replace with your live link once deployed)*

---

## 🎯 Project Overview & Research Questions

The rapid adoption of generative AI and shifting remote-work policies have reshaped compensation benchmarks across the tech industry. Using real-world salary ranges disclosed in **8,048 active job postings** across 196 technology companies, this project addresses three core analytical questions:

1. **The AI Premium:** Do specialized AI/ML roles command a statistically significant salary premium over non-AI engineering and business roles at the same experience tier?
2. **Experience & Career Progression:** How does compensation scale across seniority levels (*Entry/Junior*, *Mid-Level*, *Senior*, *Lead/Manager*, *Staff/Principal*, *Director/Executive*), and how wide do salary bands become at senior tiers?
3. **Work Mode Impact:** Is there a measurable *remote premium* or *remote discount* when comparing Fully Remote positions against On-site/Hybrid roles?

---

## 📂 Dataset & Data Provenance

* **Dataset Title:** *Tech & AI Salaries Atlas 2026: 8k+ Verified Roles*
* **Repository & Author:** Publicly available on [Kaggle](https://www.kaggle.com/datasets/muhammadahmerkhan/tech-and-ai-salaries-atlas-2026-8k-verified-roles) (curated by Muhammad Ahmer Khan).
* **Primary Data Collection Method:** Unlike self-reported salary surveys, this dataset was compiled directly from **official Applicant Tracking Systems (ATS)**—such as **Greenhouse** and **Lever**—hosted on the public career pages of **196 technology companies** (including AI-native labs like OpenAI, Anthropic, and Databricks, alongside broader SaaS and tech enterprises).
* **Data Verifiability & Scope:**
  * Contains **8,048 active job postings** collected in 2026, each linked to its original job requisition (`job_url`) and featuring legally disclosed annual USD base salary ranges (`salary_usd_low`, `salary_usd_high`).
  * Covers multiple business functions (*Engineering*, *Data & AI/ML*, *Product*, *Sales*, *Marketing*, *Operations*) and seniority levels (*Entry/Junior* through *Director/Executive*).
* **Methodological Considerations & Limitations:**
  * **Pay Transparency Bias:** Disclosed salary bands primarily reflect jurisdictions with pay transparency laws (e.g., US states like California, New York, Washington) and remote-first companies, which skews absolute figures toward North American market benchmarks.
  * **Base Compensation Only:** Figures represent annual base salary ranges and exclude equity (RSUs), performance bonuses, and sign-on packages, which form a substantial part of total compensation at senior and executive levels.
* **Data Preprocessing in R:**
  * Filtered out records with missing or non-standard compensation entries to ensure distribution integrity.
  * Derived midpoint salary (`salary_usd_mid`) and relative range spread (`salary_spread_pct`) metrics.
  * Applied logarithmic transformation (`log(salary_usd_mid)`) for parametric regression modeling to address the natural right-skewness of compensation data.

---

## ✨ Key Features of the Shiny App

* **Dynamic Multi-Criteria Filtering:** Real-time filtering by AI specialization (`is_ai_role`), seniority tier (`experience_tier`), and work arrangement (`remote_status`).
* **Interactive Data Explorer:** Searchable, sortable data table powered by `DT` for inspecting individual role benchmarks.
* **Exploratory Data Analysis (EDA):** Distribution visualizations (`ggplot2`) highlighting medians, interquartile ranges (IQR), and outliers across segments.
* **Statistical & Predictive Modeling:** On-the-fly multiple linear regression model estimating the impact of experience, AI focus, and remote work on log-transformed annual compensation.

---

## 🔍 Key Findings *(Update with your final numbers)*

* **AI Specialization:** AI/ML-focused positions show a noticeable upward shift in median compensation compared to traditional tech roles, particularly at the Senior and Staff levels.
* **Skewness & Spread:** Compensation distributions exhibit strong right-skewness; salary range spreads widen considerably at Executive and Principal tiers.
* **Work Arrangement:** *[Add 1 sentence summarizing what your charts/regression showed for Remote vs. On-site roles]*.

---

## 🛠️ Tech Stack

* **Core Language:** R
* **Web Framework & UI:** `shiny`, `bslib` (Bootstrap 5 `flatly` theme)
* **Data Manipulation:** `dplyr`
* **Visualization & Tables:** `ggplot2`, `scales`, `DT`
* **Deployment:** `rsconnect` / `shinyapps.io`

---

## 🚀 How to Run Locally

1. Clone this repository:
   ```bash
   git clone [https://github.com/your-username/tech-ai-salaries-2026-shiny.git](https://github.com/your-username/tech-ai-salaries-2026-shiny.git)
