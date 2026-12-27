# Publicar esta app en shinyapps.io
#
# Las credenciales NUNCA se escriben en el código: quien las tenga puede publicar en tu cuenta.
# 1. Crea tu cuenta en https://www.shinyapps.io y genera un token (Account > Tokens).
# 2. En R, ejecuta usethis::edit_r_environ() y agrega estas tres líneas, sin comillas:
#      SHINYAPPS_NAME=tu_cuenta
#      SHINYAPPS_TOKEN=tu_token
#      SHINYAPPS_SECRET=tu_secret
# 3. Reinicia R. El archivo .Renviron se queda en tu computadora; no lo subas a GitHub.
# 4. Abre esta carpeta como directorio de trabajo y ejecuta este script.

library(rsconnect)

credenciales <- Sys.getenv(c("SHINYAPPS_NAME", "SHINYAPPS_TOKEN", "SHINYAPPS_SECRET"))
if (any(credenciales == "")) stop("Faltan credenciales en .Renviron: lee las instrucciones de arriba.")

setAccountInfo(name   = credenciales[["SHINYAPPS_NAME"]],
               token  = credenciales[["SHINYAPPS_TOKEN"]],
               secret = credenciales[["SHINYAPPS_SECRET"]])

deployApp(appDir   = ".",
          appName  = "Tickers-App",
          appTitle = "Tickers-App",
          account  = credenciales[["SHINYAPPS_NAME"]])
