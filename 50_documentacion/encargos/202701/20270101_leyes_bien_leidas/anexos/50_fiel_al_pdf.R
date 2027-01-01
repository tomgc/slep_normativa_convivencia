# =============================================================================
# 50_fiel_al_pdf.R - el texto legal que se publica es el de los PDF oficiales.
# -----------------------------------------------------------------------------
# Dos comparaciones, sin usar el código del proyecto que lee los PDF:
#   1. Cada segmento de una norma nueva, o cuyo PDF se cambió, se busca en su PDF, leído
#      palabra por palabra y por posición (pdf_data), sin el encabezado ni el pie de cada
#      página.
#      `seguidos`: está entero y en el mismo orden. `en otro orden`: está entero, pero el
#      PDF lo trae en columnas (tablas, notas al pie) o con la ficha del sitio de origen en
#      el medio. Cuáles son ya se sabe, uno por uno: 50_en_otro_orden.txt. `ajenos`: tiene
#      una palabra que el PDF no trae, o está en otro orden sin estar en esa lista. Tiene
#      que ser 0.
#      `incompletas`: lo que se publica entero y deja fuera más letras del PDF que las de la
#      ficha del sitio de origen; y en una selección de artículos, cada uno que falta, que
#      sobra, que no empieza con su número o que no termina donde empieza el siguiente.
#      Tiene que ser 0.
#   2. Las normas cuyo PDF es el mismo conservan su texto, letra por letra.
# Los segmentos que declara `servicio_local` se buscan en el PDF de donde salen.
# Solo lee. Uso, desde la raíz del repositorio, donde <A> es esta carpeta:
#   Rscript --no-init-file <A>/50_fiel_al_pdf.R --desde=8349c49 [--plantar]
# --plantar, en memoria: cambia una palabra de un artículo, da vuelta las palabras de otro,
# borra otro entero y corta uno de la selección del Código Penal. Tiene que dar `ajenos: 2`
# e `incompletas: 2`.
# Código: 0 si no hay ajenos, incompletas ni normas cambiadas; 1 si los hay.
# =============================================================================
source("10_utils/10_locale.R")
asegurar_locale_utf8("50_fiel_al_pdf.R")
stopifnot(requireNamespace("pdftools", quietly = TRUE), requireNamespace("jsonlite", quietly = TRUE))
argumentos <- commandArgs(trailingOnly = TRUE)
desde   <- sub("^--desde=", "", grep("^--desde=", argumentos, value = TRUE))
plantar <- "--plantar" %in% argumentos
stopifnot(length(desde) == 1L)
MARGEN <- 45   # puntos: arriba y abajo van el encabezado y el pie de Ley Chile
LETRAS_FICHA <- 250L   # la ficha de Ley Chile (fechas, versión, enlaces) trae menos que esto
NORMAS <- "40_salidas/datos/normas"

limpio  <- function(x) gsub("[[:space:]\u{00A0}\u{00AD}-]+", "", x)
pegado  <- function(x) limpio(paste(x, collapse = ""))
leer    <- function(texto) jsonlite::fromJSON(texto, simplifyVector = FALSE)
palabras_pdf <- function(ruta) unlist(Map(
  function(p, alto) p$text[p$y > MARGEN & p$y < alto - MARGEN],
  pdftools::pdf_data(ruta), pdftools::pdf_pagesize(ruta)$height))

git_linea <- function(...) suppressWarnings(system2("git", c(...), stdout = TRUE, stderr = FALSE))
slugs <- sub("[.]json$", "", list.files(NORMAS, "[.]json$"))
ruta_pdf <- function(s) file.path("20_insumos/normativa", paste0(s, ".pdf"))
mismo_pdf <- vapply(slugs, function(s) identical(
  as.character(git_linea("rev-parse", "--verify", "--quiet", paste0(desde, ":", ruta_pdf(s)))),
  as.character(git_linea("hash-object", ruta_pdf(s)))), NA)

curadas <- leer("20_insumos/curaduria/metadatos_curados.json")[["normas"]]
aqui <- dirname(sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE)))
en_otro_orden <- readLines(file.path(aqui, "50_en_otro_orden.txt"), encoding = "UTF-8")

# ---- 1. Lo nuevo y lo cambiado, contra su PDF --------------------------------
cuenta <- c(seguidos = 0L, orden = 0L, ajenos = 0L); incompletas <- 0L
for (s in slugs[!mismo_pdf]) {
  norma <- leer(file.path(NORMAS, paste0(s, ".json")))
  palabras <- palabras_pdf(ruta_pdf(s))
  if (plantar && s == "ley_21809_convivencia_educativa") norma$articulos <- norma$articulos[-2L]
  letras <- vapply(norma$articulos, function(a) if (isTRUE(a$servicio_local$solo)) 0L else nchar(pegado(a$texto)), 1L)
  if (is.null(curadas[[s]][["seleccion"]]) && nchar(pegado(palabras)) - sum(letras) > LETRAS_FICHA) {
    incompletas <- incompletas + 1L; cat("incompleta | ", s, "\n", sep = "")
  }
  elegidos <- unlist(curadas[[s]][["seleccion"]][["articulos"]])
  if (!is.null(elegidos)) {
    if (plantar && s == "codigo_penal") norma$articulos[[1L]]$texto <- sub("[^ ]+ [^ ]+$", "", norma$articulos[[1L]]$texto)
    todo_el_codigo <- pegado(palabras)
    bien <- vapply(norma$articulos, function(a) {
      numero <- gsub("[^0-9a-z]", "", sub("^art-", "", a$id))
      # Sin iconv(): cómo quita las tildes depende del sistema.
      dice   <- chartr("áéíóúü", "aeiouu", tolower(gsub("[.º°]", "", pegado(a$texto))))
      lugar  <- regexpr(pegado(a$texto), todo_el_codigo, fixed = TRUE)
      sigue  <- substring(todo_el_codigo, lugar + attr(lugar, "match.length"))
      grepl(paste0("^art(iculo)?", numero), dice) && lugar > 0L && grepl("^(ART|Art|Artículo)[.]?[0-9]", sigue)
    }, NA)
    ids  <- vapply(norma$articulos, function(a) a$id, "")
    malos <- c(ids[!bien], setdiff(elegidos, ids), setdiff(ids, elegidos))
    incompletas <- incompletas + length(malos)
    if (length(malos) > 0L) cat(paste0("incompleta | ", s, " | ", malos), sep = "\n")
  }
  # La primera página también completa: la ficha trae el título del documento arriba.
  palabras <- c(palabras, pdftools::pdf_data(ruta_pdf(s))[[1]]$text)
  local <- file.path("20_insumos/normativa_servicio_local", paste0(s, "_servicio_local.pdf"))
  seguido <- pegado(palabras)
  seguido_local <- if (file.exists(local)) pegado(palabras_pdf(local)) else ""
  buscar <- function(texto, donde, id) {
    if (grepl(pegado(texto), donde, fixed = TRUE)) return("seguidos")
    piezas <- limpio(strsplit(texto, "[[:space:]]+")[[1]])
    esta <- all(vapply(unique(piezas[nzchar(piezas)]), grepl, NA, x = donde, fixed = TRUE))
    if ("--ordenes" %in% argumentos && esta) cat(s, " | ", id, "\n", sep = "")
    if (esta && paste(s, id, sep = " | ") %in% en_otro_orden) "orden" else "ajenos"
  }
  for (i in seq_along(norma$articulos)) {
    a <- norma$articulos[[i]]
    texto <- a$texto
    if (plantar && s == "ley_20845_inclusion_escolar" && i == 10L) texto <- sub("la ", "lacra ", texto, fixed = TRUE)
    if (plantar && s == "ley_21430_garantias_ninez" && a$id == "art-36") texto <- paste(rev(strsplit(texto, "[[:space:]]+")[[1]]), collapse = " ")
    clase <- buscar(texto, if (isTRUE(a$servicio_local$solo)) seguido_local else seguido, a$id)
    cuenta[clase] <- cuenta[clase] + 1L
    if (clase == "ajenos") cat("ajeno | ", s, " | ", a$id, "\n", sep = "")
    if (!is.null(a$servicio_local$texto)) {
      clase <- buscar(a$servicio_local$texto, seguido_local, paste0(a$id, " (Servicios Locales)"))
      cuenta[clase] <- cuenta[clase] + 1L
      if (clase == "ajenos") cat("ajeno | ", s, " | ", a$id, ", texto de los Servicios Locales\n", sep = "")
    }
  }
}

# ---- 2. Lo que no tenía que cambiar ------------------------------------------
todo <- function(n) pegado(vapply(n$articulos, function(a) a$texto, ""))
igual <- vapply(slugs[mismo_pdf], function(s) {
  ruta <- file.path(NORMAS, paste0(s, ".json"))
  antes <- leer(paste(git_linea("show", paste0(desde, ":", ruta)), collapse = "\n"))
  ok <- identical(todo(antes), todo(leer(ruta)))
  if (!ok) cat("cambió | ", s, "\n", sep = "")
  ok
}, NA)

cat("contra su PDF: ", sum(!mismo_pdf), " normas | segmentos: ", sum(cuenta), " | seguidos: ",
    cuenta[["seguidos"]], " | en otro orden: ", cuenta[["orden"]], " | ajenos: ", cuenta[["ajenos"]],
    " | incompletas: ", incompletas, " || mismo PDF: ", sum(mismo_pdf), " | mismo texto: ", sum(igual), "\n", sep = "")
quit(status = as.integer(cuenta[["ajenos"]] > 0L || incompletas > 0L || !all(igual)))
