# =============================================================================
# 50_auditoria.R - segunda vía de las cifras del encargo: las vuelve a obtener leyendo el
# HTML construido, los PDF y los datos de git, sin usar el código del proyecto.
# Solo lee. Uso, desde la raíz del repositorio, donde <A> es esta carpeta:
#   Rscript --no-init-file <A>/50_auditoria.R [--plantar]
# Salida esperada, al final del encargo:
#   direcciones publicadas antes: 848 | perdidas: 0
#   enlaces internos: 3098 | rotos: 0
#   páginas de tema: 17 | con todas sus normas: 17
#   páginas que dicen su versión: 22 | con la fecha de su PDF: 22 | vigentes sin fecha: 1
#   artículos con última modificación: 629 | la más reciente de Ley Chile: 629
#   notas de Ley Chile dentro del texto: 0 | artículos de otra norma: 64
#   textos de los Servicios Locales: 6 | selecciones: 2
# La vigente sin fecha es la Ley 20.911: Ley Chile fecha su versión antes de su publicación.
# --plantar, en memoria: borra un identificador, esconde una norma de un tema, corre una
# fecha, cambia una modificación y agrega una nota. Tiene que dar `perdidas: 1`, `rotos: 2`,
# `con todas sus normas: 16`, `con la fecha de su PDF: 21`, `la más reciente de Ley Chile: 628`
# y `notas…: 1`.
# Código: 0 si todo calza; 1 si no.
# =============================================================================
source("10_utils/10_locale.R")
asegurar_locale_utf8("50_auditoria.R")
stopifnot(requireNamespace("jsonlite", quietly = TRUE), requireNamespace("pdftools", quietly = TRUE))
plantar <- "--plantar" %in% commandArgs(trailingOnly = TRUE)
PARTIDA <- "8349c49"; SITIO <- "40_salidas/sitio"

calces <- function(patron, x) regmatches(x, gregexpr(patron, x, perl = TRUE))[[1]]
parte  <- function(patron, x) sub(patron, "\\1", calces(patron, x), perl = TRUE)
archivos <- list.files(SITIO, "[.]html$")
html <- vapply(archivos, function(f) paste(readLines(file.path(SITIO, f), encoding = "UTF-8", warn = FALSE), collapse = "\n"), "")
# Lo que se ve: sin el código ni los estilos de la página.
html <- gsub("(?s)<(script|style)[^>]*>.*?</\\1>", "", html, perl = TRUE)
if (plantar) {
  html[["ley_21430_garantias_ninez.html"]] <- sub('id="art-36"', "", html[["ley_21430_garantias_ninez.html"]], fixed = TRUE)
  html[["tema-violencia-y-acoso-escolar.html"]] <- sub('<div class="norma">', "<div>", html[["tema-violencia-y-acoso-escolar.html"]], fixed = TRUE)
  html[["ley_21545_tea.html"]] <- gsub("10 de marzo de 2023", "11 de marzo de 2023", html[["ley_21545_tea.html"]], fixed = TRUE)
  html[["dfl_2_subvenciones.html"]] <- sub("Última modificación: (<a[^>]*>)?[^<,]+", "Última modificación: Ley 1", html[["dfl_2_subvenciones.html"]])
  html[["ley_20911_formacion_ciudadana.html"]] <- paste(html[["ley_20911_formacion_ciudadana.html"]], "<p>Ley 21040 D.O. 24.11.2017</p>")
}
ids <- lapply(html, function(h) parte('\\sid="([^"]+)"', h))

# 1. Cada dirección publicada antes sigue llevando a un lugar que existe.
antes <- jsonlite::fromJSON(paste(system2("git", c("show", paste0(PARTIDA, ":40_salidas/datos/anclas_publicadas.json")),
                                          stdout = TRUE), collapse = "\n"), simplifyVector = FALSE)
paginas <- paste0(unlist(antes[["paginas"]]), ".html")
perdidas <- sum(!paginas %in% archivos); n <- length(paginas)
for (s in names(antes[["normas"]])) {
  anclas <- vapply(antes[["normas"]][[s]], function(a) a[["id"]], "")
  n <- n + length(anclas); perdidas <- perdidas + sum(!anclas %in% ids[[paste0(s, ".html")]])
}
cat("direcciones publicadas antes: ", n, " | perdidas: ", perdidas, "\n", sep = "")

# 2. Cada enlace entre páginas del sitio lleva a una página, y a un identificador, que existen.
enlaces <- 0L; rotos <- 0L
for (f in archivos) {
  destinos <- parte('href="([^":]*[.]html(?:#[^"]*)?|#[^"]+)"', html[[f]])
  destinos <- destinos[!startsWith(destinos, "//")]
  pagina <- sub("#.*$", "", sub("^[.]/", "", destinos)); pagina[pagina == ""] <- f
  ancla  <- ifelse(grepl("#", destinos), utils::URLdecode(sub("^[^#]*#", "", destinos)), "")
  mal <- !pagina %in% archivos | (ancla != "" & !mapply(function(p, a) a %in% ids[[p]], pagina, ancla))
  enlaces <- enlaces + length(destinos); rotos <- rotos + sum(mal)
  if (any(mal)) cat("roto | ", f, " | ", unique(destinos[mal]), "\n", sep = "")
}
cat("enlaces internos: ", enlaces, " | rotos: ", rotos, "\n", sep = "")

# Cada página de tema muestra tantas normas como dice.
temas <- grep("^tema-", archivos, value = TRUE); completos <- 0L
for (f in temas) {
  dice <- as.integer(parte("([0-9]+) normas? trata", html[[f]])[1])
  if (identical(dice, length(calces('<div class="norma">', html[[f]])))) completos <- completos + 1L else cat("tema | ", f, "\n", sep = "")
}
cat("páginas de tema: ", length(temas), " | con todas sus normas: ", completos, "\n", sep = "")

# 3. La fecha de la versión que dice cada página es la que trae su PDF.
MESES <- c("enero", "febrero", "marzo", "abril", "mayo", "junio", "julio", "agosto", "septiembre", "octubre", "noviembre", "diciembre")
CORTOS <- c("ENE", "FEB", "MAR", "ABR", "MAY", "JUN", "JUL", "AGO", "SEP", "OCT", "NOV", "DIC")
con_version <- 0L; calzan <- 0L
for (f in archivos) {
  dicho <- parte('(?s)<p class="linea">(?:(?!</p>).)*Vigente, versión del ([0-9]+ de [a-z]+ de [0-9]{4})</p>', html[[f]])[1]
  pdf <- file.path("20_insumos/normativa", sub("html$", "pdf", f))
  if (is.na(dicho) || !file.exists(pdf)) next
  con_version <- con_version + 1L
  primera <- pdftools::pdf_text(pdf)[1]
  trae <- parte("De\\s*:\\s*([0-9]{2}-[A-Z]{3}-[0-9]{4})", primera)[1]
  p <- strsplit(trae, "-", fixed = TRUE)[[1]]
  escrito <- sprintf("%d de %s de %s", as.integer(p[1]), MESES[match(p[2], CORTOS)], p[3])
  if (identical(escrito, dicho)) calzan <- calzan + 1L else cat("fecha | ", f, " | página ", dicho, " | PDF ", trae, "\n", sep = "")
}
propia <- vapply(html[grepl("^(ley|dfl|dto|codigo)_", names(html))], function(h) calces('<p class="linea"><span class="insignia">[^<]*</span>[^<]*</p>', h)[1], "")
solo_vigente <- sum(grepl("[.] Vigente</p>$", propia))
cat("páginas que dicen su versión: ", con_version, " | con la fecha de su PDF: ", calzan, " | vigentes sin fecha: ", solo_vigente, "\n", sep = "")

# 4. La última modificación que dice cada artículo es la más reciente de las guardadas.
guardado <- jsonlite::fromJSON("20_insumos/curaduria/modificaciones_ley_chile.json", simplifyVector = FALSE)
publicada <- vapply(guardado[["modificatorias"]], function(m) m[["publicada"]], "")
dichas <- 0L; correctas <- 0L
for (s in names(guardado[["normas"]])) {
  h <- html[[paste0(s, ".html")]]
  trozos <- calces('(?s)<h2 class="titulo-articulo[^>]*id="[^"]+".*?<div class="articulo"', h)
  lineas <- vapply(trozos, function(x) {
    l <- parte('(?s)<p class="linea"[^>]*>Última modificación: (.*?)</p>', x)
    if (length(l) == 0L) "" else gsub("<[^>]+>", "", l[1])
  }, "", USE.NAMES = FALSE)
  names(lineas) <- sub('(?s)^.*?\\sid="([^"]+)".*$', "\\1", trozos, perl = TRUE)
  esperadas <- vapply(guardado[["normas"]][[s]][["articulos"]], function(a) {
    fechas <- publicada[names(a)]
    paste(sort(names(a)[fechas == max(fechas)]), collapse = " y ")
  }, "")
  todos <- union(names(lineas)[lineas != ""], names(esperadas))
  dice <- vapply(strsplit(unname(lineas[todos]), " y ", fixed = TRUE), function(x) paste(sort(x), collapse = " y "), "")
  bien <- !is.na(dice) & dice == unname(esperadas[todos])
  bien[is.na(bien)] <- FALSE
  dichas <- dichas + length(todos); correctas <- correctas + sum(bien)
  if (any(!bien)) cat(paste("modificación", s, todos[!bien], dice[!bien], sep = " | "), sep = "\n")
}
cat("artículos con última modificación: ", dichas, " | la más reciente de Ley Chile: ", correctas, "\n", sep = "")

# 5. Lo que se ve en los artículos.
contar <- function(patron, x = html) sum(vapply(x, function(h) length(calces(patron, h)), 1L))
# Los dictámenes sí citan así en sus propias notas al pie.
de_ley <- html[grepl("^(ley|dfl|dto|codigo)_", names(html))]
notas  <- contar("D\\.O\\. [0-9]{2}\\.[0-9]{2}\\.[0-9]{4}", de_ley)
ajenos <- contar('<h2 class="titulo-articulo[^>]*>[^<]*<span data-pagefind-weight="0">(?:transitorio )?(?:de la|del) ')
cat("notas de Ley Chile dentro del texto: ", notas, " | artículos de otra norma: ", ajenos, "\n", sep = "")
locales <- contar("<strong>Texto para los establecimientos de los Servicios Locales</strong>")
cat("textos de los Servicios Locales: ", locales, " | selecciones: ",
    contar("<strong>Selección de artículos[.]?</strong>", html[startsWith(names(html), "codigo_")]), "\n", sep = "")
quit(status = as.integer(perdidas > 0L || rotos > 0L || calzan != con_version || completos != length(temas) || correctas != dichas || notas > 0L))
