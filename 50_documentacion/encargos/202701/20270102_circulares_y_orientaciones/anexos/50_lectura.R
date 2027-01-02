# =============================================================================
# 50_lectura.R - la biblioteca que lee los PDF en esta máquina, ¿da lo mismo que la de la
# copia de prueba? Lee de tres formas los cuatro PDF que se cortan por secciones (de corrido,
# por celdas y palabra por palabra, con el tamaño de cada una) y compara la huella de cada
# lectura con 50_lectura_esperada.txt.
# Solo lee. Uso, desde la raíz del repositorio, donde <A> es esta carpeta:
#   Rscript --no-init-file <A>/50_lectura.R [--escribir]
# Salida: `distinta | <pdf> | <forma>` por cada una que difiere y, al final, `lecturas: 12 |
# iguales: 12`. Código 1 si alguna difiere. --escribir la usó la copia de prueba.
# =============================================================================
source("10_utils/10_locale.R")
asegurar_locale_utf8("50_lectura.R")
aqui <- dirname(sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE)[1]))
tabla <- do.call(rbind, strsplit(grep("^T", readLines(file.path(aqui, "50_archivos.txt"), encoding = "UTF-8"), value = TRUE), " | ", fixed = TRUE))
POR_SECCIONES <- c("circular_586_autismo", "circular_707_no_discriminacion", "orientacion_ley_21809", "orientacion_desregulacion_autismo")
huella <- function(x) {
  f <- tempfile(); on.exit(unlink(f))
  writeBin(charToRaw(enc2utf8(paste(x, collapse = "\n"))), f)
  unname(tools::md5sum(f))
}
salida <- unlist(lapply(POR_SECCIONES, function(s) {
  fila <- tabla[basename(tabla[, 4]) == paste0(s, ".pdf"), ]
  ruta <- Filter(file.exists, c(fila[3], fila[4]))[1]
  d <- pdftools::pdf_data(ruta, font_info = TRUE)
  palabras <- unlist(lapply(d, function(p) paste(p$text, round(p$font_size))))
  paste(s, c("corrido", "celdas", "palabras"),
        c(huella(pdftools::pdf_text(ruta)), huella(pdftools::pdf_text(ruta, raw = TRUE)), huella(palabras)), sep = " | ")
}))
esperada <- file.path(aqui, "50_lectura_esperada.txt")
if ("--escribir" %in% commandArgs(trailingOnly = TRUE)) { writeLines(salida, esperada); quit(status = 0L) }
distinta <- !salida %in% readLines(esperada, encoding = "UTF-8")
for (x in salida[distinta]) cat("distinta | ", sub(" [|] [0-9a-f]{32}$", "", x), "\n", sep = "")
cat("lecturas: ", length(salida), " | iguales: ", sum(!distinta), "\n", sep = "")
quit(status = as.integer(any(distinta)))
