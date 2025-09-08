# Water Level Prediction and Severity Analysis for Flood Management
## Overview
This project focuses on predicting water levels and analyzing their severity to aid in flood management and disaster preparedness. Using a dataset provided by Waterapp, we applied various statistical and machine learning techniques in R to extract insights and build predictive models.

## Key Findings
- **Strong Predictor:** Water level is a highly significant predictor of event severity, with an almost perfect logistic regression model (AUC: 0.9997).
- **Critical Thresholds:** Critical events are consistently associated with water levels below 25%, while INFO events dominate at levels near 100%.
- **Effective Clustering:** K-Means clustering successfully grouped locations into three distinct categories (Low, Moderate, High water levels) for targeted resource allocation.
- ** Accurate Forecasting:** The ARIMA model provided reliable 30-day forecasts for water levels, enabling proactive management.


## Installation & Execution
1.  **Install R Packages:** Run the `install_packages.R` script in RStudio to install all dependencies.
2.  **Run Analysis:** Execute the R scripts in the `notebooks/` folder in sequential order.
3.  **View Results:** All outputs, including plots and results, are saved in the `outputs/` folder.

## Methodology
- **Data Preprocessing:** Handled missing values using multiple imputation (`mice` package) and converted data types.
- **Exploratory Data Analysis (EDA):** Used ANOVA, Tukey's HSD, and Chi-Squared tests to understand relationships between variables.
- **Predictive Modeling:**
  - **Logistic Regression:** Predicts CRITICAL events from water levels.
  - **ARIMA Time Series Forecasting:** Predicts water levels for the next 30 days.
- **Clustering:** Applied K-Means to group locations by average water level.

## Results Summary
| Model / Technique | Key Result | Interpretation |
| :--- | :--- | :--- |
| Logistic Regression | AUC = 0.9997 | Near-perfect classification of severity. |
| ARIMA Forecasting | 30-day forecast generated | Enables proactive water level management. |
| K-Means Clustering | 3 distinct clusters identified | Allows for targeted resource allocation. |
| ANOVA & Tukey's HSD | p-value < 2e-16 | Confirms severity levels have significantly different water levels. |

## Authors
- Swarada Joshi(https://github.com/SwaradaJoshi20)
- Vidya Jadhav

Under the guidance of Dr. Gurudas, Centre for Sustainable Development, Gokhale Institute, Pune.