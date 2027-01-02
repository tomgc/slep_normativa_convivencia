# =============================================================================
# 50_verificar.R - comprueba que una tarea del encargo quedó instalada tal como se
# probó: compara el md5 de cada archivo que la tarea toca con el que tenía en la copia
# de prueba (50_md5_por_tarea.txt).
# -----------------------------------------------------------------------------
# Solo lee. Uso, desde la raíz del repositorio, donde <A> es esta carpeta:
#   Rscript --no-init-file <A>/50_verificar.R --tarea=T3
#   Rscript --no-init-file <A>/50_verificar.R --tarea=final   (lo último de cada archivo)
# Salida: una línea por archivo distinto y, al final, `comparados: <n> | difieren: <k>`.
# Código: 0 si ninguno difiere; 1 si alguno; 2 si falta algo para comparar.
# =============================================================================
source("10_utils/10_locale.R")
asegurar_locale_utf8("50_verificar.R")

argumentos <- commandArgs(trailingOnly = FALSE)
aqui  <- dirname(sub("^--file=", "", grep("^--file=", argumentos, value = TRUE)[1]))
tarea <- sub("^--tarea=", "", grep("^--tarea=", argumentos, value = TRUE))
lineas <- readLines(file.path(aqui, "50_md5_por_tarea.txt"), encoding = "UTF-8")
partes <- strsplit(lineas[!startsWith(lineas, "#")], " | ", fixed = TRUE)
tabla <- data.frame(tarea = vapply(partes, `[`, "", 1L), ruta = vapply(partes, `[`, "", 2L),
                    md5 = vapply(partes, `[`, "", 3L))
if (length(tarea) != 1L || !tarea %in% c(tabla$tarea, "final")) {
  message("falta --tarea=T1 ... T9 o --tarea=final"); quit(status = 2L)
}
pedido <- if (tarea == "final") tabla[!duplicated(tabla$ruta, fromLast = TRUE), ] else tabla[tabla$tarea == tarea, ]
# Lectura completa: cada línea de la tabla tiene sus tres partes y su md5 entero.
stopifnot(all(lengths(partes) == 3L), all(grepl("^[0-9a-f]{32}$", tabla$md5)), nrow(pedido) > 0L)
hoy <- unname(tools::md5sum(pedido$ruta))
distinto <- is.na(hoy) | hoy != pedido$md5
for (i in which(distinto)) cat("difiere | ", pedido$ruta[i], " | esperado ", pedido$md5[i], " | obtenido ",
                               if (is.na(hoy[i])) "no existe" else hoy[i], "\n", sep = "")
cat("comparados: ", nrow(pedido), " | difieren: ", sum(distinto), "\n", sep = "")
quit(status = as.integer(any(distinto)))
