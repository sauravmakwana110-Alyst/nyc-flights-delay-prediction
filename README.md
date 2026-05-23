# NYC Flights Arrival Delay Prediction

Predicting flight arrival delays using **multiple linear regression** and **stepwise model selection** in R, applied to the `nycflights` dataset from the `openintro` package.

Built as the capstone project for the Multivariate Statistics course — Predictive Analytics (Sem 1), Conestoga College.

---

## Objective

Identify the key factors driving arrival delays for flights departing New York City airports (JFK, LGA, EWR) and build a model that can predict arrival delay in minutes for a new flight.

---

## Dataset

**Source:** `openintro::nycflights` (built-in R package — no download needed)

| Variable | Description |
|---|---|
| `arr_delay` | Arrival delay in minutes (target) |
| `dep_delay` | Departure delay in minutes |
| `air_time` | Time in air (minutes) |
| `distance` | Flight distance (miles) |
| `month`, `day`, `hour` | Departure timing |
| `carrier` | Airline carrier code |
| `origin` | Departure airport (JFK / LGA / EWR) |
| `dest` | Destination airport |

---

## Methodology

### 1. Full model
Fit a multiple linear regression with all available predictors:

```r
rmodel <- lm(arr_delay ~ dep_delay + air_time + distance +
               month + day + hour + carrier + origin + dest,
             data = prjdata)
summary(rmodel)
```

### 2. Residual diagnostics
- **Residuals vs Fitted** plot — checks linearity and homoscedasticity
- **Normal Q-Q plot** — checks normality of residuals

### 3. Stepwise model selection
Used AIC-based stepwise selection (`step()`) to drop non-significant predictors and arrive at the optimal model:

```r
stepwise_rmodel <- step(rmodel)
summary(stepwise_rmodel)
```

### 4. Prediction
Applied the final model to predict arrival delay for a sample flight:

```r
predict_data <- data.frame(
  dep_delay = 10, air_time = 180, distance = 1000,
  month = 6, day = 15, hour = 10,
  carrier = 'AA', origin = 'JFK', dest = 'LAX'
)
predict(stepwise_rmodel, newdata = predict_data)
```

---

## Key Findings

- **Departure delay** is the strongest predictor of arrival delay — a 1-minute departure delay corresponds to roughly a 1-minute arrival delay
- **Air time** and **distance** have a moderating effect on delay propagation
- **Carrier** and **destination** contribute meaningful variance; certain routes and airlines show systematically higher delays
- Residual range spans ~200 units, indicating variability not captured by available predictors (e.g. weather, ATC)
- Stepwise selection reduced model complexity while retaining predictive accuracy

---

## Repo Structure

```
nyc-flights-delay-prediction/
│
├── README.md
├── .gitignore
│
├── analysis/
│   └── project_main.R        # Full regression, stepwise selection, prediction
│
├── labs/                     # Supporting skill labs (progression from simple → complex)
│   ├── lab01_intro_regression.R        # Simple linear regression (Auto mpg)
│   ├── lab02_categorical_predictors.R  # Categorical variables, boxplots, origin factor
│   ├── lab03_residual_diagnostics.R    # Residual plots, linearity assessment
│   ├── lab04_interaction_terms.R       # Interaction terms (horsepower × origin)
│   ├── lab05_cross_validation.R        # 10-fold cross-validation, Boston dataset
│   ├── lab06_logistic_regression.R     # Logistic regression, Titanic survival
│   ├── lab07_decision_tree.R           # Decision tree with rpart
│   ├── lab09_pca.R                     # PCA on banknote data, scree plot
│   └── lab10_logistic_cv.R             # CV logistic regression, 94.5% accuracy (WDBC)
│
├── report/
│   └── Project_1_Report.docx   # Full written analysis and interpretation
│
└── outputs/                    # Plots saved from analysis (residuals, Q-Q)
```

---

## How to Run

**Prerequisites:** R (≥ 4.0) with the following packages:

```r
install.packages(c("openintro", "dplyr", "tidyverse", "ISLR2",
                   "caret", "rpart", "rpart.plot", "factoextra",
                   "stargazer", "leaps", "rsample", "glmnet", "mclust"))
```

**Run the main analysis:**

```r
source("analysis/project_main.R")
```

No external data files needed — all datasets are loaded from R packages.

---

## Skills Demonstrated

`Multiple Linear Regression` · `Stepwise Model Selection (AIC)` · `Residual Diagnostics` · `Logistic Regression` · `Decision Trees` · `PCA` · `10-Fold Cross-Validation` · `dplyr` · `ggplot2` · `caret` · `R`

---

## Academic Context

**Course:** Multivariate Statistics (STAT8021)  
**Program:** Post-Graduate Diploma in Predictive Analytics  
**Institution:** Conestoga College, Ontario, Canada  
**Semester:** Fall 2024
