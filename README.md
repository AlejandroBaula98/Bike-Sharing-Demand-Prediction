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
| `Final.Rmd` | Editable R Markdown report containing code and analysis. |
| `Final.html` | Rendered report with visualizations and model results. |
| `day.csv` | Original daily bike-sharing dataset from UCI. |
| `README.md` | Project documentation. |

## 🚀 Installation and Execution

### Requirements

- R
- RStudio (recommended)

Install the required R packages:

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

The multiple linear regression results were independently reproduced using the recovered dataset and matched the original academic report.
