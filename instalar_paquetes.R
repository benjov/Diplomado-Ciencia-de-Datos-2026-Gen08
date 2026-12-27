# Instala los paquetes de R que usan los .Rmd y las apps del módulo.
# Ejecútalo una sola vez. Solo instala los que te falten.

paquetes <- c(
  # Base
  "tidyverse", "rmarkdown", "knitr", "readxl", "reshape2", "scales", "zoo", "zip",
  # Gráficas y tablas
  "ggplot2", "hrbrthemes", "plotly", "stargazer", "arsenal", "DT",
  # Modelos
  "caret", "MASS", "car", "lmtest", "sandwich", "glmtoolbox", "mfx", "erer", "e1071", "foreign",
  "betareg", "lattice",
  # Causalidad
  "dagitty",
  # Servicios web y finanzas
  "httr", "jsonlite", "quantmod",
  # Apps
  "shiny", "rsconnect", "htmltools", "usethis"
)

faltan <- setdiff(paquetes, rownames(installed.packages()))

if (length(faltan) > 0) {
  install.packages(faltan, repos = "https://cloud.r-project.org")
}

faltan <- setdiff(paquetes, rownames(installed.packages()))
if (length(faltan) == 0) {
  cat("Listo: todos los paquetes están instalados.\n")
} else {
  cat("No se pudieron instalar:", paste(faltan, collapse = ", "), "\n")
}
