# =============================================================================
# 50_archivos.R - pone en su lugar los PDF de una tarea, según 50_archivos.txt.
# Uso, desde la raíz del repositorio, donde <A> es esta carpeta (lo llama 50_instalar.sh):
#   Rscript --no-init-file <A>/50_archivos.R --tarea=T3 --comprobar   (solo lee)
#   Rscript --no-init-file <A>/50_archivos.R --tarea=T3 --instalar
#   Rscript --no-init-file <A>/50_archivos.R --tarea=T3 --devolver    (lo llama 50_deshacer.sh)
# --comprobar: cada PDF está en su origen, o ya en su destino, con el md5 esperado.
# --instalar: lo copia a su destino, vuelve a comparar el md5 y escribe cada destino.
# --devolver: deja los PDF otra vez en su origen.
# Ningún PDF se borra. «mover» saca el original de la carpeta de los textos por cargar y lo
# guarda en 40_salidas/intermedios/textos_cargados/: la lista maestra ya lo nombra por su
# ruta nueva, y dos copias en la carpeta que ella revisa la contradicen.
# Código: 0 si todo está; 1 si falta o difiere alguno, y entonces no cambia nada.
# =============================================================================
source("10_utils/10_locale.R")
asegurar_locale_utf8("50_archivos.R")
todos <- commandArgs(trailingOnly = FALSE)
aqui  <- dirname(sub("^--file=", "", grep("^--file=", todos, value = TRUE)[1]))
tarea <- sub("^--tarea=", "", grep("^--tarea=", todos, value = TRUE))
accion <- intersect(c("--comprobar", "--instalar", "--devolver"), todos)
stopifnot(length(tarea) == 1L, length(accion) == 1L)

lineas <- readLines(file.path(aqui, "50_archivos.txt"), encoding = "UTF-8")
partes <- strsplit(lineas[!startsWith(lineas, "#")], " | ", fixed = TRUE)
stopifnot(all(lengths(partes) == 5L))
tabla <- as.data.frame(do.call(rbind, partes))
names(tabla) <- c("tarea", "accion", "origen", "destino", "md5")
stopifnot(all(tabla$accion %in% c("copiar", "mover")), all(grepl("^[0-9a-f]{32}$", tabla$md5)))
pedido <- tabla[tabla$tarea == tarea, ]
if (nrow(pedido) == 0L) quit(status = 0L)

CARGADOS <- "40_salidas/intermedios/textos_cargados"
md5     <- function(ruta) unname(tools::md5sum(ruta))
mueve   <- pedido$accion == "mover"
apartar <- function(ruta) file.path(CARGADOS, basename(ruta))
if (accion == "--devolver") {
  vuelven <- pedido$origen[mueve & !file.exists(pedido$origen) & file.exists(apartar(pedido$origen))]
  if (length(vuelven) > 0L) stopifnot(all(file.rename(apartar(vuelven), vuelven)))
  cat("devueltos: ", length(vuelven), "\n", sep = "")
  quit(status = 0L)
}
listo <- !is.na(md5(pedido$destino)) & md5(pedido$destino) == pedido$md5
falta <- !listo & (is.na(md5(pedido$origen)) | md5(pedido$origen) != pedido$md5)
if (any(falta)) {
  cat(paste0("no está, o no es el esperado: ", pedido$origen[falta]), sep = "\n")
  quit(status = 1L)
}
if (accion == "--comprobar") quit(status = 0L)
for (i in which(!listo)) {
  dir.create(dirname(pedido$destino[i]), showWarnings = FALSE, recursive = TRUE)
  stopifnot(file.copy(pedido$origen[i], pedido$destino[i], overwrite = TRUE, copy.mode = FALSE),
            identical(md5(pedido$destino[i]), pedido$md5[i]))
}
# El original se aparta solo después de comprobar que su copia es idéntica.
dir.create(CARGADOS, showWarnings = FALSE)
salen <- pedido$origen[mueve & file.exists(pedido$origen)]
if (length(salen) > 0L) stopifnot(all(file.rename(salen, apartar(salen))))
cat(pedido$destino, sep = "\n")
