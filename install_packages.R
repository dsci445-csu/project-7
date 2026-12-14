# Run once after cloning: installs everything the paper and slides need.
pkgs <- c("cfbfastR", "dplyr", "purrr", "tidyr", "ggplot2", "tidymodels",
          "xgboost", "nnet", "knitr", "rmarkdown", "tinytex")
missing <- setdiff(pkgs, rownames(installed.packages()))
if (length(missing)) {
  install.packages(setdiff(missing, "cfbfastR"))
  if ("cfbfastR" %in% missing) {
    ok <- tryCatch({ install.packages("cfbfastR"); requireNamespace("cfbfastR", quietly = TRUE) },
                   error = function(e) FALSE, warning = function(w) FALSE)
    if (!ok) { install.packages("pak"); pak::pak("sportsdataverse/cfbfastR") }
  }
}
# The paper knits to PDF with xelatex; install a LaTeX distribution if you have none.
if (!tinytex::is_tinytex() && Sys.which("xelatex") == "") tinytex::install_tinytex()
message("Setup complete.")
