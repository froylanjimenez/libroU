# ============================================================
# initLesson.R — Lección 3: Vectores y Matrices
# Crea los objetos disponibles para el estudiante
# ============================================================

# Altitudes de parcelas en la Sierra Nevada de Santa Marta
alturas_msnm <- c(0, 650, 1200, 2000, 2800, 3800, 5000)

# Temperatura estimada por gradiente adiabático (°C/km = 6.5)
temperatura   <- 28.5 - (alturas_msnm / 1000) * 6.5

# Mensaje al cargar
message("Objetos disponibles: alturas_msnm, temperatura")
message("Gradiente altitudinal de la Sierra Nevada de Santa Marta")
