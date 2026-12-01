# Introducción al Lenguaje de Programación Estadístico

**Aplicado a Estadística Descriptiva e Inferencial**

Liliana Margarita Vitola Garrido · Froylan José Jiménez Sánchez
Universidad de Sucre · Primera edición 2026

> **¿Por dónde empiezo?** Lea la [Guía de uso del libro (PDF)](guias/Guia_de_uso_del_libro.pdf). Explica qué material trae cada capítulo y enlaza cada archivo.

---

## Descargas rápidas

| Recurso | Enlace |
|---|---|
| Libro completo (PDF, 324 págs.) | [Introduccion_Lenguaje_Estadistico_libro_completo.pdf](libro/Introduccion_Lenguaje_Estadistico_libro_completo.pdf) |
| Guía de uso | [Guia_de_uso_del_libro.pdf](guias/Guia_de_uso_del_libro.pdf) |
| Todo el repositorio (ZIP) | [libroU-main.zip](https://github.com/froylanjimenez/libroU/archive/refs/heads/main.zip) |

## Material por capítulo

| Capítulo | PDF | Texto y código | Diapositivas | Scripts R |
|---|---|---|---|---|
| 1. Introducción a R | [PDF](libro/capitulos/Cap01_Introduccion_a_R.pdf) | [cap01](capitulos/cap01_introduccion_r.md) | [Parte 1](diapositivas/slides_cap01_parte1.pdf) · [Parte 2](diapositivas/slides_cap01_parte2.pdf) | [graficos_cap1.R](scripts/graficos_cap1.R) · [curso swirl](swirl_course/) |
| 2. Estadística descriptiva | [PDF](libro/capitulos/Cap02_Estadistica_Descriptiva.pdf) | [cap02](capitulos/cap02_estadistica_descriptiva.md) | [Parte 1](diapositivas/slides_cap02_parte1.pdf) · [Parte 2](diapositivas/slides_cap02_parte2.pdf) | [graficos_cap2.R](scripts/graficos_cap2.R) |
| 3. Inferencia estadística | [PDF](libro/capitulos/Cap03_Inferencia_Estadistica.pdf) | [cap03](capitulos/cap03_inferencia_estadistica.md) | [Parte 1](diapositivas/slides_cap03_parte1.pdf) · [Parte 2](diapositivas/slides_cap03_parte2.pdf) | [graficos_cap3.R](scripts/graficos_cap3.R) |
| 4. Regresión y modelos | [PDF](libro/capitulos/Cap04_Regresion_y_Modelos.pdf) | [cap04](capitulos/cap04_regresion_modelos.md) | (sin diapositivas) | [cap04_modelo_multiple_palma.R](scripts/cap04_modelo_multiple_palma.R) · [graficos_cap4.R](scripts/graficos_cap4.R) |
| Apéndices | [PDF](libro/capitulos/Apendices_Tablas_Referencias_Glosario.pdf) | [Bibliografía](capitulos/apendice_bibliografia.md) · [Glosario](capitulos/apendice_glosario.md) | | |

## Bases de datos

| Archivo | Registros | Variables |
|---|---|---|
| [biodiversidad_sierra.csv](data/biodiversidad_sierra.csv) | 200 | especie, altura_msnm, temperatura_C, humedad_relativa, zona_vida |
| [palma_cesar.csv](data/palma_cesar.csv) | 150 | municipio, variedad, toneladas_ha, fertilizante_kg, precipitacion_mm |
| [logistica_puerto_baq.csv](data/logistica_puerto_baq.csv) | 100 | fecha, tipo_carga, num_contenedores, tiempo_carga_horas, eficiencia_porcentaje |

Puede cargarlas en R directamente desde GitHub:

```r
library(readr)
repo <- "https://raw.githubusercontent.com/froylanjimenez/libroU/main/data/"
biodiversidad <- read_csv(paste0(repo, "biodiversidad_sierra.csv"))
palma         <- read_csv(paste0(repo, "palma_cesar.csv"))
logistica     <- read_csv(paste0(repo, "logistica_puerto_baq.csv"))
```

## Requisitos

- R ≥ 4.2 y RStudio Desktop
- Paquetes: `install.packages(c("tidyverse", "moments", "psych", "car", "lmtest", "corrplot", "swirl"))`

## Estructura del repositorio

```
libro/          PDF del libro completo y un PDF por capítulo
capitulos/      Texto fuente de cada capítulo (Markdown, legible en GitHub)
data/           Bases de datos en CSV
diapositivas/   Presentaciones en PDF (caps. 1–3); fuentes Beamer en latex/
scripts/        Scripts de R (datos, figuras, ejemplos) y compile.sh
swirl_course/   Curso interactivo de swirl para el Capítulo 1
guias/          Guía de uso del libro y guía de instalación de swirl
figures/        Figuras usadas en el libro
latex/          Fuentes LaTeX del libro y de las diapositivas
```

## Compilar el libro desde las fuentes

Requiere TeX Live 2023 o posterior con LuaLaTeX:

```bash
cd latex
lualatex introduccion_lenguaje_estadistico.tex   # ejecutar 3 veces para índice y enlaces
```

Las fuentes Beamer de las diapositivas (`slides_cap0N_parteM.tex`) están en `latex/`.
Guía de uso: `lualatex Guia_de_uso_del_libro.tex` dentro de `guias/`.

## Erratas y sugerencias

Abra un [issue](https://github.com/froylanjimenez/libroU/issues).
