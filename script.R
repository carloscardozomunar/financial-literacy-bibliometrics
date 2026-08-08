# =============================================================================
# Computational Methods and Machine Learning Models for Financial Literacy
# Assessment: A Bibliometric and Technical Review
#
# Script de analisis bibliometrico
# Software: R 4.6.1 / bibliometrix (Aria & Cuccurullo, 2017)
# Corpus: 125 documentos de Scopus (extraccion del 6 de agosto de 2026)
# =============================================================================


# -----------------------------------------------------------------------------
# 1. PREPARACION DEL ENTORNO
# -----------------------------------------------------------------------------

# Instalar el paquete (solo la primera vez)
# install.packages("bibliometrix")

library(bibliometrix)


# -----------------------------------------------------------------------------
# 2. CARGA DEL CORPUS
# -----------------------------------------------------------------------------
# El archivo corpus_125_scopus.csv contiene los 125 documentos incluidos
# tras el cribado PRISMA, con las columnas originales de la exportacion
# de Scopus (resumen, palabras clave de autor, palabras clave indexadas,
# afiliaciones y referencias citadas).

M <- convert2df("corpus_125_scopus.csv", dbsource = "scopus", format = "csv")

dim(M)   # 125 documentos


# -----------------------------------------------------------------------------
# 3. ANALISIS DESCRIPTIVO DEL CORPUS
# -----------------------------------------------------------------------------

resultados <- biblioAnalysis(M)
summary(resultados, k = 10)


# -----------------------------------------------------------------------------
# 4. LEYES BIBLIOMETRICAS
# -----------------------------------------------------------------------------

# Ley de Bradford: dispersion de las fuentes
b <- bradford(M)
head(b$table, 20)

# Ley de Lotka: productividad de los autores
l <- lotka(M)
l$AuthorProd


# -----------------------------------------------------------------------------
# 5. ESTRUCTURA CONCEPTUAL: RED DE CO-OCURRENCIA DE PALABRAS CLAVE
# -----------------------------------------------------------------------------
# Se usan las palabras clave de autor (DE) y no las indexadas (ID), porque
# las indexadas estaban ausentes en el 50,6% del corpus depurado frente al
# 15,9% de las de autor.
#
# Se remueve el termino "financial literacy" porque aparece en 66 de los 125
# documentos: al estar presente en casi todo el corpus no aporta informacion
# discriminante y aplana la estructura de la red.
#
# Parametros reportados en la metodologia:
#   - Normalizacion: association strength
#   - Algoritmo de agrupamiento: Louvain
#   - Nodos: 35 | Aristas minimas: 2 | Nodos aislados removidos
#   - Modularidad obtenida: 0,605 (3 comunidades)

red_matriz <- biblioNetwork(M,
                            analysis      = "co-occurrences",
                            network       = "author_keywords",
                            sep           = ";",
                            remove.terms  = c("financial literacy"))

red <- networkPlot(red_matriz,
                   normalize       = "association",
                   n               = 35,
                   Title           = "",
                   type            = "fruchterman",
                   size            = 12,
                   size.cex        = TRUE,
                   labelsize       = 1.4,
                   label.cex       = TRUE,
                   label.n         = 35,
                   edges.min       = 2,
                   remove.isolates = TRUE,
                   curved          = TRUE,
                   alpha           = 0.75,
                   cluster         = "louvain")

# Modularidad y composicion de las comunidades
red$modularity
red$cluster_res

# Exportar la figura en alta resolucion
png("Fig3_red_coocurrencia.png", width = 3000, height = 2200, res = 300)
networkPlot(red_matriz,
            normalize = "association", n = 35, Title = "",
            type = "fruchterman", size = 12, size.cex = TRUE,
            labelsize = 1.4, label.cex = TRUE, label.n = 35,
            edges.min = 2, remove.isolates = TRUE, curved = TRUE,
            alpha = 0.75, cluster = "louvain")
dev.off()


# -----------------------------------------------------------------------------
# 6. MAPA TEMATICO
# -----------------------------------------------------------------------------
# Semilla fijada para garantizar reproducibilidad.
# Parametros: campo DE, 250 terminos, frecuencia minima 4, sin lematizacion,
# 2 etiquetas por cluster.

set.seed(1234)

mapa <- thematicMap(M,
                    field    = "DE",
                    n        = 250,
                    minfreq  = 4,
                    stemming = FALSE,
                    size     = 0.4,
                    n.labels = 2,
                    repel    = TRUE)

plot(mapa$map)

# Exportar la figura en alta resolucion
png("Fig2_mapa_tematico.png", width = 2600, height = 2200, res = 300)
plot(mapa$map)
dev.off()


# -----------------------------------------------------------------------------
# 7. REPRODUCIBILIDAD
# -----------------------------------------------------------------------------
# Pegar aqui abajo, como comentario, la salida de sessionInfo()

sessionInfo()

# --- SALIDA DE sessionInfo() ---
#
# R version 4.6.1 (2026-06-24)
# Platform: aarch64-apple-darwin23
# Running under: macOS Tahoe 26.6
#
# Matrix products: default
# BLAS:   /System/Library/Frameworks/Accelerate.framework/Versions/A/Frameworks/vecLib.framework/Versions/A/libBLAS.dylib
# LAPACK: /Library/Frameworks/R.framework/Versions/4.6/Resources/lib/libRlapack.dylib;  LAPACK version 3.12.1
#
# locale:
# [1] en_US.UTF-8/en_US.UTF-8/en_US.UTF-8/C/en_US.UTF-8/en_US.UTF-8
#
# time zone: America/Bogota
# tzcode source: internal
#
# attached base packages:
# [1] stats  graphics  grDevices  utils  datasets  methods  base
#
# other attached packages:
# [1] bibliometrix_5.4.1
#
# loaded via a namespace (and not attached):
#  [1] tidyselect_1.2.1       viridisLite_0.4.3      dplyr_1.2.1            farver_2.1.2           S7_0.2.2
#  [6] fastmap_1.2.0          janeaustenr_1.0.0      promises_1.5.0         XML_3.99-0.23          digest_0.6.39
# [11] mime_0.13              lifecycle_1.0.5        qpdf_1.4.1             tokenizers_0.3.0       magrittr_2.0.5
# [16] compiler_4.6.1         rlang_1.3.0            tools_4.6.1            igraph_2.3.3           tidytext_0.4.3
# [21] data.table_1.18.4      knitr_1.51             askpass_1.2.1          labeling_0.4.3         htmlwidgets_1.6.4
# [26] bit_4.6.0              plyr_1.8.9             RColorBrewer_1.1-3     ca_0.71.1              withr_3.0.3
# [31] purrr_1.2.2            pubmedR_1.0.2          contentanalysis_1.1.1  grid_4.6.1             xtable_1.8-8
# [36] ggplot2_4.0.3          scales_1.4.0           cli_3.6.6              rmarkdown_2.31         crayon_1.5.3
# [41] generics_0.1.4         otel_0.2.0             stringdist_0.9.17      httr_1.4.8             tzdb_0.5.0
# [46] visNetwork_2.1.4       readxl_1.5.0           stringr_1.6.0          rscopus_0.9.0          parallel_4.6.1
# [51] cellranger_1.1.0       base64enc_0.1-6        vctrs_0.7.3            Matrix_1.7-5           jsonlite_2.0.0
# [56] hms_1.1.4              bit64_4.8.2            ggrepel_0.9.8          plotly_4.12.1          tidyr_1.3.2
# [61] glue_1.8.1             stringi_1.8.9          gtable_0.3.6           later_1.4.8            shinycssloaders_1.1.0
# [66] tibble_3.3.1           pillar_1.11.1          htmltools_0.5.9        bibliometrixData_0.3.0 R6_2.6.1
# [71] httr2_1.3.0            vroom_1.7.1            shiny_1.14.0           evaluate_1.0.5         lattice_0.22-9
# [76] readr_2.2.0            rentrez_1.2.4          SnowballC_0.7.1        openxlsx_4.2.8.1       openalexR_3.1.0
# [81] httpuv_1.6.17          Rcpp_1.1.2             zip_3.0.2              dimensionsR_0.0.3      xfun_0.60
# [86] forcats_1.0.1          pdftools_3.9.0         pkgconfig_2.0.3
#
# -------------------------------
