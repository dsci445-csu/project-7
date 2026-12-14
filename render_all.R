# Knits the paper (PDF) and the slides (HTML). Run from the repo root.
stopifnot(file.exists("DSCI_Final_Paper.Rmd"), file.exists("DSCI_Final_Slides_ioslides.Rmd"))
rmarkdown::render("DSCI_Final_Paper.Rmd")
rmarkdown::render("DSCI_Final_Slides_ioslides.Rmd")
