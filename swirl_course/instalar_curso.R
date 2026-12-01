# ============================================================
# INSTALACIÓN DEL CURSO SWIRL
# Estadística con R - Universidad de Sucre
# Mg. Liliana Vitola Garrido
# ============================================================

# 1. Instalar swirl si no está instalado
if (!requireNamespace("swirl", quietly = TRUE)) {
  install.packages("swirl")
}

library(swirl)

# 2. Instalar el curso desde el directorio local
# Ajusta la ruta si es necesario
ruta_curso <- file.path(getwd(), "Estadistica_con_R_UniSucre")

if (!dir.exists(ruta_curso)) {
  stop("No se encontró el directorio del curso.
       Asegúrate de ejecutar este script desde la carpeta 'swirl_course/'.")
}

install_course_directory(ruta_curso)

# 3. Mensaje de inicio
cat("\n====================================================\n")
cat("  Curso instalado: Estadistica_con_R_UniSucre\n")
cat("  Lecciones disponibles:\n")
cat("    1. Por Que R\n")
cat("    2. Primeros Pasos en R\n")
cat("    3. Vectores y Matrices\n")
cat("    4. Data Frames, NA y Factores\n")
cat("    5. Logica y Funciones\n")
cat("====================================================\n")
cat("\nPara iniciar el curso, ejecuta:\n")
cat("  library(swirl)\n")
cat("  swirl()\n\n")
