# 🚲 Bike Sharing Demand Prediction

An academic data science project focused on predicting daily bike-sharing demand using historical rental data, weather conditions, and calendar-based features.

Developed in R, the project combines exploratory data analysis, statistical analysis, feature engineering, and machine learning to compare the predictive performance of three regression models.

## 🛠️ Technologies and Tools

- R
- RStudio
- R Markdown
- Data Visualization
- Statistical Analysis
- Multiple Linear Regression
- Regression Trees
- Random Forest

## Dataset

The project uses the Bike Sharing dataset from the UCI Machine Learning Repository, containing historical rental observations from the Capital Bikeshare system.

| Attribute | Description |
|---|---|
| Period | 2011–2012 |
| Observations | 731 daily records |
| Target Variable | Total daily bicycle rentals (`cnt`) |
| Predictors | Calendar and weather-related variables |
| Problem Type | Supervised Regression |

The original dataset is publicly available through the [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/275/bike+sharing+dataset).

## Project Objectives

- Identify temporal and weather-related patterns in bike-sharing demand.
- Explore relationships between rental demand and explanatory variables.
- Develop and evaluate multiple regression models.
- Compare predictive performance using a chronological testing period.
- Identify potential limitations when predicting high-demand days.

## Methodology

### Exploratory Data Analysis

- Analysis of monthly rental demand.
- Weekday and weekend demand comparison.
- Analysis of temperature and rental demand.
- Identification of seasonal and weather-related patterns.
- Statistical summaries and data visualization.

### Data Preparation

- Data quality assessment.
- Calendar-based feature engineering.
- Selection of relevant predictor variables.
- Chronological separation of training and testing data.

### Training and Testing

The dataset was divided chronologically to preserve the temporal order of the observations.

| Dataset | Observations | Percentage |
|---|---:|---:|
| Training | 584 | 80% |
| Testing | 147 | 20% |

All three models were evaluated using the same testing period.

## Predictive Models

| Model | Description |
|---|---|
| Multiple Linear Regression | Estimates demand through linear relationships between predictor variables. |
| Regression Tree | Captures nonlinear relationships through decision-based partitions. |
| Random Forest | Combines multiple regression trees to generate predictions. |

## 📊 Model Performance

The models were compared using Root Mean Squared Error (RMSE), Mean Absolute Error (MAE), and reported predictive R².

| Model | RMSE | MAE | Predictive R² |
|---|---:|---:|---:|
| **Multiple Linear Regression** | **1,200.87** | **882.23** | **0.5896** |
| Regression Tree | 1,309.63 | 1,079.72 | 0.5119 |
| Random Forest | 1,619.18 | 1,486.37 | 0.2540 |

RMSE and MAE are expressed in bicycle rentals.

### Key Findings

- Multiple Linear Regression achieved the lowest prediction errors during the testing period.
- The Regression Tree provided intermediate predictive performance.
- Random Forest struggled to estimate high-demand observations.
- Across the 37 observations in the highest-demand group, Random Forest underestimated demand by approximately 2,019 rentals per day on average.

These results highlight the importance of comparing model performance rather than assuming that more complex algorithms will always produce better predictions.

## Repository Structure

```text
Bike-Sharing-Demand-Prediction/
├── Final.html
└── README.md
```

## Viewing the Complete Report

The complete academic report is available in HTML format and documents the analysis, R code, visualizations, model comparisons, and results.

1. Open [Final.html](Final.html).
2. Download the file from GitHub.
3. Open the downloaded HTML file in your web browser.

R and RStudio are not required to view the rendered report.

## Reproducibility

The original dataset remains publicly available through UCI.

The repository currently provides the rendered HTML report. A standalone R or R Markdown source file and the corresponding dataset are required to conveniently reproduce the complete analysis in RStudio.

## Limitations

- The dataset covers only two years of historical observations.
- Model evaluation is based on a single chronological train-test split.
- Predictive performance may vary across different periods and bike-sharing systems.
- The reported results do not guarantee equivalent performance on unseen future data.

## Skills Demonstrated

- Exploratory Data Analysis
- Data Preparation
- Feature Engineering
- Statistical Analysis
- Data Visualization
- Supervised Machine Learning
- Regression Modeling
- Model Evaluation
- Predictive Analytics
- Analytical Reporting

## Data Source and Reference

Fanaee-T, H. (2013). Bike Sharing [Dataset]. UCI Machine Learning Repository.

- [Original Dataset](https://archive.ics.uci.edu/dataset/275/bike+sharing+dataset)
- [DOI: 10.24432/C5W894](https://doi.org/10.24432/C5W894)

## Project Context

Developed as part of an academic group project in Data Science, applying statistical learning and predictive modeling techniques to a real-world urban mobility problem.
