# =====================================================================
# Capítulo 4, Sección 4: regresión múltiple de palma de aceite (Cesar)
# Reproduce las salidas de las secciones 4.6 y 4.7 del libro corregido.
# Ejecutar completo (Ctrl + Shift + Enter en RStudio).
# =====================================================================

# --- Paquetes (se instalan solo si no están) -------------------------
if (!require(readr))  install.packages("readr")
if (!require(car))    install.packages("car")
if (!require(lmtest)) install.packages("lmtest")
library(readr)    # read_csv() (incluido en tidyverse)
library(car)      # vif()
library(lmtest)   # bptest()

# --- Datos (igual que en la Sección 0 del capítulo) ------------------
repo <- "https://raw.githubusercontent.com/froylanjimenez/libroU/"
repo <- paste0(repo, "main/data/")

palma <- read_csv(paste0(repo, "palma_cesar.csv"))

# CLAVE: convertir las variables categóricas a factor.
# Sin esto, as.numeric(palma$variedad) en pairs() produce el aviso
# "NAs introducidos por coerción" y los puntos quedan sin color.
palma$variedad  <- factor(palma$variedad)
palma$municipio <- factor(palma$municipio)

str(palma)
table(palma$variedad)   # Dura 18 | Hibrido OxG 14 | Tenera 118

# --- 4.6 Visualización exploratoria ----------------------------------
pairs(palma[, c("toneladas_ha", "fertilizante_kg", "precipitacion_mm")],
      pch  = 16,
      col  = as.numeric(palma$variedad),   # requiere que variedad sea factor
      main = "Palma de Aceite — Cesar: relaciones bivariadas")

# --- 4.6 Ajuste del modelo múltiple ----------------------------------
modelo_multi <- lm(toneladas_ha ~ fertilizante_kg + precipitacion_mm + variedad,
                   data = palma)
summary(modelo_multi)
# Debe dar: R² = 0.5864, R² ajustado = 0.575, F = 51.4 on 4 and 145 DF

# --- R² simple vs. ajustado ------------------------------------------
cat("R² simple:   ", round(summary(modelo_multi)$r.squared,     4), "\n")
cat("R² ajustado: ", round(summary(modelo_multi)$adj.r.squared, 4), "\n")

# --- Multicolinealidad (VIF) -----------------------------------------
vif(modelo_multi)

# --- Predicción para la finca de Codazzi (variedad Ténera) -----------
nueva_finca <- data.frame(
  fertilizante_kg  = 300,
  precipitacion_mm = 1950,
  variedad         = factor("Tenera", levels = levels(palma$variedad))
)
pred_nueva_finca <- predict(modelo_multi,
                            newdata  = nueva_finca,
                            interval = "prediction",
                            level    = 0.95)
cat("Rendimiento predicho para la nueva finca de Codazzi:\n")
print(round(pred_nueva_finca, 2))
# Debe dar: fit 16.76, lwr 12.28, upr 21.24

# --- Diagnóstico del modelo ------------------------------------------
par(mfrow = c(2, 2))
plot(modelo_multi)
par(mfrow = c(1, 1))

bptest(modelo_multi)                    # BP = 1.5278, p = 0.8217
shapiro.test(residuals(modelo_multi))   # W = 0.9795, p = 0.02438
