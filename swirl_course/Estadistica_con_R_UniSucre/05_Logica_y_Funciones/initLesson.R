# ============================================================
# initLesson.R — Lección 5: Lógica y Funciones
# ============================================================

# Dataset de biodiversidad Sierra Nevada (versión reducida)
set.seed(42)
n_zonas <- c(49, 56, 43, 26, 26)
names(n_zonas) <- c("Bosque Seco Tropical",
                    "Bosque Humedo Tropical",
                    "Bosque Muy Humedo Montano",
                    "Bosque Nublado",
                    "Paramo")

biodiversidad <- data.frame(
  zona_vida     = rep(names(n_zonas), times = n_zonas),
  altura_msnm   = c(
    round(runif(49,   0,  800)),
    round(runif(56,  800, 1800)),
    round(runif(43, 1800, 2800)),
    round(runif(26, 2800, 3800)),
    round(runif(26, 3800, 5500))
  ),
  temperatura_C = NA,
  stringsAsFactors = FALSE
)
biodiversidad$temperatura_C <- round(
  28.5 - (biodiversidad$altura_msnm / 1000) * 6.5 + rnorm(200, 0, 1.2), 1
)

# Altitudes para ejercicios
alturas <- c(200, 1500, 3000, 4500)

message("Objetos disponibles: biodiversidad (200 obs), alturas, n_zonas")
