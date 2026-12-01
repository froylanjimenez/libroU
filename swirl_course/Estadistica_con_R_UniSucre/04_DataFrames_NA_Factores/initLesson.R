# ============================================================
# initLesson.R — Lección 4: Data Frames, NA y Factores
# ============================================================

# Dataset de parcelas de la Sierra Nevada (versión reducida)
parcelas <- data.frame(
  id               = 1:5,
  zona_vida        = c("Seco", "Humedo", "Montano", "Nublado", "Paramo"),
  altura_msnm      = c(400,  1200, 2200, 3200, 4100),
  temperatura_C    = c(26.9, 20.7, 14.2,  8.0,  2.0),
  humedad_relativa = c(68,   82,   91,    96,   81),
  stringsAsFactors = FALSE
)

# Dataset con NA para práctica
set.seed(7)
temperatura_campo <- c(25.3, 22.1, NA, 18.7, NA, 15.0, 11.2, 8.5)

message("Objetos disponibles: parcelas, temperatura_campo")
message("parcelas: data frame de 5 parcelas de la Sierra Nevada")
message("temperatura_campo: vector con algunos NA")
