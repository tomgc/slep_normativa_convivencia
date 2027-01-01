# =============================================================================
# 50_texto_intacto.R - comprueba que ningún texto legal cambió: compara, segmento por
# segmento, el identificador, la etiqueta y el texto de cada norma con los que había en
# el commit de partida.
# -----------------------------------------------------------------------------
# Solo lee. Uso, desde la raíz del repositorio, donde <A> es esta carpeta:
#   Rscript --no-init-file <A>/50_texto_intacto.R --desde=efc338d
#   Rscript --no-init-file <A>/50_texto_intacto.R --desde=efc338d --plantar   (control:
#       cambia una letra en memoria y tiene que dar 1)
# Salida: `normas: 25 | segmentos: 806 | distintos: 0`. Código 0 si no hay distintos.
# =============================================================================
source("10_utils/10_locale.R")
asegurar_locale_utf8("50_texto_intacto.R")
argumentos <- commandArgs(trailingOnly = TRUE)
desde <- sub("^--desde=", "", grep("^--desde=", argumentos, value = TRUE))
stopifnot(length(desde) == 1L, requireNamespace("jsonlite", quietly = TRUE))

carpeta <- "40_salidas/datos/normas"
rutas <- system2("git", c("ls-tree", "--name-only", desde, paste0(carpeta, "/")), stdout = TRUE)
segmentos <- function(texto) {
  n <- jsonlite::fromJSON(paste(texto, collapse = "\n"), simplifyVector = FALSE)
  vapply(n[["articulos"]], function(a) paste(a[["id"]], a[["etiqueta"]], a[["texto"]], sep = "\u{1}"), "")
}
antes <- lapply(rutas, function(r) segmentos(system2("git", c("show", paste0(desde, ":", r)), stdout = TRUE)))
hoy   <- lapply(rutas, function(r) if (file.exists(r)) segmentos(readLines(r, encoding = "UTF-8")) else character(0))
if ("--plantar" %in% argumentos) hoy[[1]][1] <- sub("a", "e", hoy[[1]][1])
distintos <- sum(mapply(function(a, h) if (length(a) != length(h)) max(length(a), length(h)) else sum(a != h), antes, hoy))
cat("normas: ", length(rutas), " | segmentos: ", sum(lengths(antes)), " | distintos: ", distintos, "\n", sep = "")
quit(status = as.integer(distintos > 0L))
