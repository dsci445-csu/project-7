# CFB Win Probability Model (DSCI 445)

This project compares four statistical and machine learning approaches for predicting college football win probability using cfbfastR play-by-play data:

- Logistic Regression
- Generalized Additive Model (GAM-style logistic regression with spline terms)
- XGBoost
- Neural Network

The models estimate the probability that the team currently in possession of the ball will ultimately win the game.

**Data:** FBS vs. FBS games from the 2023–2025 seasons

- Training: 2023–2024
- Testing: 2025

## Authors

- Gavin Cooper
- Daniel Lucas
- Andreas Anastassiades
- Joel Trutwin

---

# Repository Structure

| File | Description |
|--------|-------------|
| `DSCI_Final_Paper.Rmd` | Main paper. Contains the data download, preprocessing, XGBoost, GAM, and logistic regression analyses. Knits to PDF. |
| `DSCI_Final_Slides_ioslides.Rmd` | Main slide deck created with ioslides. Pulls analysis chunks directly from `DSCI_Final_Paper.Rmd`. |
| `DSCI group 7 slides.Rmd` | Backup slide deck created with xaringan using slide images. Does not depend on other project files. |
| `Final_neural_network_Dsci445.Rmd` | Neural network development file using the `nnet` package. Saves intermediate `.rds` objects. |
| `GAM_DSCI445.Rmd` | Generalized Additive Model development file. |
| `XGboost_DSCI445.Rmd` | XGBoost development file. |
| `andreas-logistic-regression/` | Logistic regression development files, rendered output, and supporting cached `.rds` files. |
| `install_packages.R` | One-time package installation script. |
| `render_all.R` | Renders the final paper and ioslides presentation. |
| `espn_wp.png` | ESPN win probability screenshot used in the presentation. |
| `LICENSE`, `README.md`, `.gitignore` | Standard repository files. |

---

# Running the Project

Clone the repository and open the project root in RStudio.

## Install Required Packages

```r
source("install_packages.R")
```

## Render All Outputs

```r
source("render_all.R")
```

This generates:

- `DSCI_Final_Paper.pdf`
- `DSCI_Final_Slides_ioslides.html`



---

# Rendering Backup Slides

The backup xaringan slides can be rendered separately:

```r
rmarkdown::render("DSCI group 7 slides.Rmd")
```

Requirements:

```r
install.packages("xaringan")
```

---

# Data

No data snapshot is stored in the repository.

Each knit downloads fresh play-by-play data directly from cfbfastR:

```r
cfbfastR::load_cfb_pbp(2023:2025)
```

As a result:

- Internet access is required.
- Results may change slightly if upstream data are updated.

---

# Caching

The initial render performs all model tuning and can take a significant amount of time.

Subsequent renders are substantially faster because knitr caches intermediate results.

Git-ignored cache directories:

```
*_cache/
```

The paper and presentation maintain separate cache directories, so each workflow only needs to be tuned once.

Additionally, the logistic regression analysis writes:

```
logistic_cv_results.rds
```

to the project directory.

---

# Project Notes

The following files were individual team-member development environments:

- `GAM_DSCI445.Rmd`
- `XGboost_DSCI445.Rmd`
- `Final_neural_network_Dsci445.Rmd`
- `andreas-logistic-regression/`

These files are not knitted by the final paper or presentation.

Only:

- `DSCI_Final_Paper.Rmd`
- `DSCI_Final_Slides_ioslides.Rmd`

are used to produce the final deliverables.

