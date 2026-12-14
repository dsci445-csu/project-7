# CFB Win Probability Model (DSCI 445)

Compares logistic regression, GAM, XGBoost, and a neural network for college football win probability
(cfbfastR play-by-play, train 2023-2024, test 2025).

## Files
| File | What it is |
|---|---|
| `DSCI_Final_Paper.Rmd` | The paper. Contains all of the analysis code; knits to PDF. |
| `DSCI_Final_Slides_ioslides.Rmd` | The slides. Reuses the paper's code chunks, so keep both files in the same folder. Knits to HTML. |
| `LICENSE`, `README.md` | Already in the repo. |
| `data_snapshot.rds` | Saved play-by-play and schedule data so everyone gets identical results. |
| `install_packages.R` | One-time package setup. |
| `render_all.R` | Knits the paper and the slides. |
| `espn_wp.png` (optional) | Screenshot of ESPN's win probability chart for the last slide. |

## How to run
1. Clone the repo and open the folder in R or RStudio (working directory = repo root).
2. `source("install_packages.R")`
3. `source("render_all.R")`

The first knit runs all of the model tuning and takes a long time. Results are cached in `*_cache/` folders,
so later knits are faster. The paper and the slides each have their own cache, so each tunes once.

If `data_snapshot.rds` is missing, the first knit downloads the data (internet required) and saves it.
Re-downloaded data may differ slightly from the snapshot, which can change the numbers.

## Outputs
`DSCI_Final_Paper.pdf` and `DSCI_Final_Slides_ioslides.html`. Slide math (MathJax) loads from the
internet; the slides need a connection for the two formulas to render.

## Notes
- `andreas-logistic-regression/`, `GAM_DSCI445.Rmd`, `XGboost_DSCI445.Rmd`, and `Final_neural_network_Dsci445.Rmd` are the
  individual working files. The paper and the slides do not use them.
- The slides need these labeled chunks in `DSCI_Final_Paper.Rmd`: packages, download-data, shared-data, xgb-cv,
  xgb-final, gam-setup, gam-screen, gam-tune, gam-final, logistic, nn-data, nn-model, helpers. Do not rename them.
