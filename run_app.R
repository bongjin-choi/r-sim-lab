# Launch the interactive app: open this file in RStudio and click [Source].
if (!requireNamespace("shiny", quietly = TRUE)) install.packages("shiny")
shiny::runApp("app", launch.browser = TRUE)
