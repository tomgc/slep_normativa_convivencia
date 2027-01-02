# =============================================================================
# probar_atribucion.R - prueba de a qué norma se atribuye cada artículo transcrito.
# -----------------------------------------------------------------------------
# Primero con una ley armada en memoria; después con el corpus y con el sitio construido.
# No escribe nada.
# Uso, desde la raiz del repositorio:  Rscript tests/probar_atribucion.R
# =============================================================================

source(here::here("10_utils", "10_utils.R"))
instalar_si_falta(c("jsonlite", "stringi", "fs", "here"))
source(here::here("10_utils", "10_configuracion.R"))
source(here::here("10_utils", "10_citas.R"))
source(here::here("10_utils", "10_atribucion.R"))

fallas <- 0L
comprobar <- function(caso, bien) {
  cat(sprintf("  %-5s %s\n", if (isTRUE(bien)) "PASA" else "FALLA", caso))
  if (!isTRUE(bien)) fallas <<- fallas + 1L
}

cat("Una ley armada\n")
art <- function(etiqueta, texto) list(id = slugificar(sub("culo", "", etiqueta)), etiqueta = etiqueta,
                                      es_articulo = TRUE, texto = texto)
ley <- list(slug = "ley_9", tipo = "ley", numero = "9", anio = 2020L, publicada = "2020-01-01", articulos = list(
  art("Artículo 1", "\"Artículo 1.- Introdúcense las siguientes modificaciones en la ley N° 20.000:\n\n1. Reemplázase el artículo 7 por el siguiente:"),
  art("Artículo 7", "\"Artículo 7.- Texto nuevo.\".\n\n2. Agréganse los siguientes artículos 8 y 9:"),
  art("Artículo 8", "\"Artículo 8.- Otro."),
  art("Artículo 9", "Artículo 9.- Otro más.\".\n\n3. Reemplázase el inciso primero del artículo 10 por el siguiente:"),
  art("Artículo 10", "\"Artículo 10.- Empieza distinto.\"."),
  art("Artículo 2", "Artículo 2.- Introdúcense las siguientes modificaciones al Código del Trabajo: 1. Agrégase el siguiente artículo 3:"),
  art("Artículo 3", "\"Artículo 3.- Del código.\"."),
  art("Artículo 3", "Artículo 3.- Esta ley regirá desde su publicación."),
  art("Artículo primero transitorio", "Artículo primero.- Lo transitorio.")))
otra <- list(slug = "ley_20000", tipo = "ley", numero = "20000", anio = 2005L, publicada = "2005-01-01",
  articulos = list(
    c(art("Artículo 7", "Artículo 7.- Texto nuevo."), list(modificaciones = list(list(publicada = "2020-01-01")))),
    c(art("Artículo 8", "Artículo 8.- Cambiado."), list(modificaciones = list(list(publicada = "2024-01-01"))))))
comprobar("separa los propios de los ajenos",
          identical(articulos_ajenos(ley[["articulos"]]), c(NA, 1L, 1L, 1L, 1L, NA, 6L, NA, NA)))
r <- atribuir(list(ley, otra))[[1]][["articulos"]]
nombres <- vapply(r, function(a) a[["etiqueta"]], character(1))
comprobar("el nombre dice de qué norma es", identical(nombres[2:5], paste(
  paste("Artículo", 7:10), "de la Ley 20.000")))
comprobar("de un código que no está en el sitio, también", identical(nombres[7], "Artículo 3 del Código del Trabajo"))
comprobar("los propios y los transitorios no cambian",
          identical(nombres[c(1, 6, 8, 9)], c("Artículo 1", "Artículo 2", "Artículo 3", "Artículo primero transitorio")))
comprobar("lee qué ordena la ley", identical(
  vapply(r[c(2:5, 7)], function(a) a[["ajeno"]][["ordena"]], character(1)),
  c("reemplaza", "agrega", "agrega", "modifica", "agrega")))
comprobar("sabe si después cambió",
          identical(r[[2]][["ajeno"]][["cambio_despues"]], FALSE) && identical(r[[3]][["ajeno"]][["cambio_despues"]], TRUE))

sigue <- lapply(r[2:5], function(a) partes_ajeno(a[["texto"]])[["sigue"]])
comprobar("sabe dónde termina lo transcrito y vuelve a hablar la ley", identical(sigue, list(
  "2. Agréganse los siguientes artículos 8 y 9:", NULL,
  "3. Reemplázase el inciso primero del artículo 10 por el siguiente:", NULL)))

cat("El corpus\n")
normas <- lapply(fs::dir_ls(ruta_normas(), glob = "*.json"), jsonlite::fromJSON, simplifyVector = FALSE)
names(normas) <- vapply(normas, function(n) n[["slug"]], character(1))
de <- function(slug, id) Filter(function(a) a[["id"]] == id, normas[[slug]][["articulos"]])[[1]]
comprobar("el acoso escolar de la Ley 21.809 se cita como Ley General de Educación, artículo 16 B",
          identical(de("ley_21809_convivencia_educativa", "art-16-b")[["etiqueta"]],
                    "Artículo 16 B de la Ley General de Educación"))
comprobar("el mismo artículo, en la Ley 20.536 de 2011, avisa que después cambió",
          isTRUE(de("ley_20536_violencia_escolar", "art-16-b")[["ajeno"]][["cambio_despues"]]))
comprobar("un artículo sin comillas lleva la orden que lo antecede",
          identical(Filter(function(a) identical(a[["ajeno"]][["articulo"]], "Artículo 457"),
                           normas[["ley_19968_tribunales_familia"]][["articulos"]])[[1]][["ajeno"]][["ordena"]], "reemplaza"))
ajenos <- unlist(lapply(normas, function(n) lapply(n[["articulos"]], function(a) a[["ajeno"]])), recursive = FALSE)
ajenos <- Filter(Negate(is.null), ajenos)
comprobar(sprintf("todo artículo ajeno dice qué se ordena con él (%d)", length(ajenos)),
          length(ajenos) > 0L && all(vapply(ajenos, function(j) is.character(j[["ordena"]]), logical(1))))
# Lo que abre con comillas y no quedó atribuido, salvo el primer artículo de cada ley.
sin_norma <- unlist(lapply(Filter(function(n) identical(n[["tipo"]], "ley"), normas), function(n) {
  a <- Filter(function(a) isTRUE(a[["es_articulo"]]), n[["articulos"]])[-1]
  malos <- Filter(function(x) grepl(REGEX_ABRE_COMILLAS, x[["texto"]], perl = TRUE) && is.null(x[["ajeno"]]), a)
  if (length(malos)) paste(n[["slug"]], vapply(malos, function(x) x[["id"]], character(1)))
}))
comprobar(sprintf("ningún artículo entre comillas quedó sin su norma (%d)", length(sin_norma)), length(sin_norma) == 0L)
if (length(sin_norma)) cat(paste0("        ", sin_norma), sep = "\n")
# Un número que comparten dos normas del sitio no puede quedar como si fuera de otra.
en_sitio <- vapply(Filter(function(n) !is.null(n[["numero"]]), normas), function(n)
  paste(TIPOS_EN_NOMBRE[[n[["tipo"]]]], formatear_numero(n[["numero"]])), character(1))
perdidos <- Filter(function(j) is.null(j[["slug"]]) && j[["norma"]] %in% en_sitio, ajenos)
comprobar(sprintf("ninguno apunta fuera teniendo su norma aquí (%d)", length(perdidos)), length(perdidos) == 0L)

# Donde la ley vuelve a hablar empieza una orden numerada, sus disposiciones transitorias o
# la promulgación. Y dentro de lo transcrito no queda ninguna orden.
partes <- unlist(lapply(normas, function(n) lapply(
  Filter(function(a) !is.null(a[["ajeno"]]), n[["articulos"]]), function(a) partes_ajeno(a[["texto"]]))), recursive = FALSE)
con_mas <- Filter(function(p) !is.null(p[["sigue"]]), partes)
ORDEN <- "(?:[0-9]+|[a-z])[ ]?[.)]-? *[A-ZÁÉÍÓÚ][a-záéíóú]+(?:se|nse)\\b"
comprobar(sprintf("lo que sigue a lo transcrito es de la ley (%d de %d)", length(con_mas), length(partes)),
          length(con_mas) > 0L && all(grepl(paste0("^(?:", ORDEN, "|Disposiciones transitorias|Habiéndose cumplido)"),
                                            vapply(con_mas, function(p) p[["sigue"]], character(1)), perl = TRUE)))
comprobar("lo transcrito no trae órdenes de la ley",
          !any(grepl(paste0("\n\n", ORDEN), vapply(partes, function(p) p[["transcrito"]], character(1)), perl = TRUE)))

cat("Las páginas\n")
titulos <- unlist(lapply(fs::dir_ls(ruta_salidas("sitio"), glob = "*.html"), function(f)
  grep("<h2 class=\"titulo-articulo", readLines(f, encoding = "UTF-8", warn = FALSE), value = TRUE, fixed = TRUE)))
sin_peso <- grep("data-pagefind-weight=\"0\"", titulos, value = TRUE, fixed = TRUE)
otros <- sin_peso[!grepl("^[^>]*>art[íi]culo ", sub("^[[:space:]]*", "", sin_peso), ignore.case = TRUE)]
comprobar(sprintf("solo pierde peso en la búsqueda lo que sigue al número de un artículo (%d de %d)",
                  length(sin_peso), length(titulos)), length(sin_peso) > 0L && length(otros) == 0L)
if (length(otros)) cat(paste0("        ", trimws(otros)), sep = "\n")

lineas <- sum(vapply(fs::dir_ls(ruta_salidas("sitio"), glob = "*.html"), function(f)
  length(grep("Hasta aquí el artículo transcrito", readLines(f, encoding = "UTF-8", warn = FALSE), fixed = TRUE)), integer(1)))
comprobar(sprintf("cada vez que la ley vuelve a hablar, la página lo dice (%d)", lineas), lineas == length(con_mas))

cat("\nfallas: ", fallas, "\n", sep = "")
if (fallas > 0L) quit(status = 1L)
