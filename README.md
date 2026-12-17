# 🚲 Bike Sharing Demand Prediction

An academic data science project focused on predicting daily bike-sharing demand using historical rental data, weather conditions, and calendar-based features.

Developed in R, the project combines exploratory data analysis, statistical analysis, feature engineering, and machine learning to compare three regression models.

## 🛠️ Technologies and Tools

- R
- RStudio
- R Markdown
- Tidyverse
- ggplot2
- Caret
- Lubridate
- Random Forest
- Rpart
- Knitr

## Dataset

| Attribute | Description |
|---|---|
| Source | UCI Machine Learning Repository |
| Period | 2011–2012 |
| Observations | 731 daily records |
| Original Variables | 16 |
| Target Variable | Total daily bicycle rentals (`cnt`) |
| Problem Type | Supervised Regression |

The original daily dataset is included in the repository as `day.csv`.

## Project Objectives

- Identify temporal and weather-related patterns in bike-sharing demand.
- Explore relationships between rental demand and explanatory variables.
- Develop and evaluate regression models.
- Compare predictive performance using chronological validation.
- Analyze prediction errors during high-demand periods.

## Methodology

### Exploratory Data Analysis

- Monthly and seasonal demand analysis.
- Weekday and weekend comparisons.
- Weather and temperature analysis.
- Descriptive statistics and outlier detection.
- Correlation analysis and data visualization.

### Data Preparation

- Missing value and duplicate detection.
- Calendar-based feature engineering.
- Categorical variable transformation.
- Predictor selection.
- Prevention of target leakage.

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
| Multiple Linear Regression | Estimates demand through linear relationships between predictors. |
| Regression Tree | Captures nonlinear relationships through decision-based partitions. |
| Random Forest | Combines multiple regression trees to generate predictions. |

## 📊 Model Performance

| Model | RMSE | MAE | Predictive R² |
|---|---:|---:|---:|
| **Multiple Linear Regression** | **1,200.87** | **882.23** | **0.5896** |
| Regression Tree | 1,309.63 | 1,079.72 | 0.5119 |
| Random Forest | 1,619.18 | 1,486.37 | 0.2540 |

RMSE and MAE are expressed in bicycle rentals.

### Key Findings

- Multiple Linear Regression achieved the lowest prediction errors.
- Regression Tree provided intermediate predictive performance.
- Random Forest struggled to estimate high-demand observations.
- Random Forest underestimated all 37 observations in the highest-demand group, with an average error of approximately 2,019 rentals per day.

These results highlight the importance of comparing models rather than assuming that more complex algorithms will always perform better.

## Repository Structure

```text
Bike-Sharing-Demand-Prediction/
├── Final.R
├── Final.Rmd
├── Final.html
├── day.csv
└── README.md
```

| File | Description |
|---|---|
| `Final.R` | R source code for data analysis and predictive modeling. |
| `Final.Rmd` | Editable R Markdown report. |
| `Final.html` | Rendered report with visualizations and model results. |
| `day.csv` | Original daily bike-sharing dataset. |
| `README.md` | Project documentation. |

## 🚀 Installation and Execution

### Requirements

- R
- RStudio (recommended)

Install the required packages:

```r
install.packages(c("tidyverse", "caret", "randomForest",
                   "rpart", "lubridate", "knitr", "rmarkdown"))
```

### Running the Analysis

1. Download or clone the repository.
2. Open the project folder in RStudio.
3. Set the repository folder as the working directory.
4. Open `Final.R` and select **Source with Echo**.

Alternatively, execute:

```r
source("Final.R", echo = TRUE)
```

### Viewing the Complete Report

Download [Final.html](Final.html) and open it in your web browser.

To regenerate the report, open `Final.Rmd` in RStudio and select **Knit**.

## Reproducibility

The repository includes the R source code, editable R Markdown report, and original dataset.

The multiple linear regression results were independently reproduced using Python and the recovered dataset, matching the original academic report.

Full execution of all three models in R has not yet been independently revalidated.

## Limitations

- The dataset covers only two years of historical observations.
- Model evaluation is based on a single chronological train-test split.
- Predictive performance may vary across different periods and bike-sharing systems.
- The reported results do not guarantee equivalent performance on future data.

## Skills Demonstrated

- Exploratory Data Analysis
- Data Cleaning and Preparation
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
