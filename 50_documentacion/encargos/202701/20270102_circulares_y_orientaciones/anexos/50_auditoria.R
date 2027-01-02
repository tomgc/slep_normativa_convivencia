# =============================================================================
# 50_auditoria.R - segunda vía de las cifras del encargo: las vuelve a obtener leyendo el
# HTML construido, los PDF y los datos de git, sin usar el código del proyecto.
# Solo lee. Uso, desde la raíz del repositorio, donde <A> es esta carpeta:
#   Rscript --no-init-file <A>/50_auditoria.R [--plantar]
# La salida esperada está en la sección 7 del encargo.
# --plantar, en memoria: borra un identificador, esconde una norma de un tema y quita el aviso
# de una orientación, una línea de «cambió otra norma» y el aviso de una página transcrita, y
# agrega dos palabras a un artículo. Tiene que dar `perdidas: 1`, `rotos: 2`, `con todos sus
# documentos: 16`, `quién las publica: 3`, `a la vista en su lugar: 32`, `cambiaron otra
# norma: 47` e `iguales a los de los datos: 1771`.
# Código: 0 si todo calza; 1 si no.
# =============================================================================
source("10_utils/10_locale.R")
asegurar_locale_utf8("50_auditoria.R")
stopifnot(requireNamespace("jsonlite", quietly = TRUE), requireNamespace("pdftools", quietly = TRUE))
plantar <- "--plantar" %in% commandArgs(trailingOnly = TRUE)
PARTIDA <- "a3555d2"; SITIO <- "40_salidas/sitio"
leer   <- function(ruta) jsonlite::fromJSON(paste(readLines(ruta, encoding = "UTF-8", warn = FALSE), collapse = "\n"), simplifyVector = FALSE)
calces <- function(patron, x) regmatches(x, gregexpr(patron, x, perl = TRUE))[[1]]
parte  <- function(patron, x) sub(patron, "\\1", calces(patron, x), perl = TRUE)
archivos <- list.files(SITIO, "[.]html$")
html <- vapply(archivos, function(f) paste(readLines(file.path(SITIO, f), encoding = "UTF-8", warn = FALSE), collapse = "\n"), "")
# Lo que se ve: sin el código ni los estilos de la página.
html <- gsub("(?s)<(script|style)[^>]*>.*?</\\1>", "", html, perl = TRUE)
if (plantar) {
  cambiar <- function(f, a, b) html[[f]] <<- sub(a, b, html[[f]], fixed = TRUE)
  cambiar("ley_21430_garantias_ninez.html", 'id="art-36"', "")
  cambiar("tema-violencia-y-acoso-escolar.html", '<div class="norma">', "<div>")
  cambiar("orientacion_ley_21809.html", "<strong>No es una norma.</strong>", "")
  cambiar("ley_19968_tribunales_familia.html", "Este artículo cambió otra norma.", "")
  cambiar("rex_860_reglamentos_parvularia.html", "<strong>El punto ii cambió en 2019.</strong>", "")
  cambiar("ley_21545_tea.html", 'id="cuerpo-art-1">', 'id="cuerpo-art-1">de más')
}
ids <- lapply(html, function(h) parte('\\sid="([^"]+)"', h))
contar <- function(patron, x = html) sum(vapply(x, function(h) length(calces(patron, h)), 1L))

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

# 2. Cada enlace entre páginas del sitio, y cada PDF enlazado, existen.
enlaces <- 0L; rotos <- 0L
for (f in archivos) {
  destinos <- parte('href="([^":]*[.]html(?:#[^"]*)?|#[^"]+)"', html[[f]])
  destinos <- destinos[!startsWith(destinos, "//")]
  pagina <- sub("#.*$", "", sub("^[.]/", "", destinos)); pagina[pagina == ""] <- f
  ancla  <- ifelse(grepl("#", destinos), utils::URLdecode(sub("^[^#]*#", "", destinos)), "")
  mal <- !pagina %in% archivos | (ancla != "" & !mapply(function(p, a) a %in% ids[[p]], pagina, ancla))
  pdfs <- parte('href="(pdf/[^"]+)"', html[[f]])
  enlaces <- enlaces + length(destinos) + length(pdfs); rotos <- rotos + sum(mal) + sum(!file.exists(file.path(SITIO, pdfs)))
  if (any(mal)) cat("roto | ", f, " | ", unique(destinos[mal]), "\n", sep = "")
}
cat("enlaces internos: ", enlaces, " | rotos: ", rotos, "\n", sep = "")

# 3. Cada página de tema muestra tantos documentos como dice.
temas <- grep("^tema-", archivos, value = TRUE); completos <- 0L
for (f in temas) {
  frase <- calces("[^<>]* (trata|tratan) este tema", html[[f]])[1]
  dice <- sum(as.integer(calces("[0-9]+", frase)))
  if (identical(dice, length(calces('<div class="norma">', html[[f]])))) completos <- completos + 1L else cat("tema | ", f, "\n", sep = "")
}
cat("páginas de tema: ", length(temas), " | con todos sus documentos: ", completos, "\n", sep = "")

# 4. Lo que orienta lo dice, dice quién lo publica, y ninguna norma dice eso de sí misma.
orientan <- grepl("^(orientacion|protocolo)_", archivos)
de_norma <- grepl("^(ley|codigo|dfl|dto|circular|rex|dictamen)_", archivos)
rotulo <- grepl("<strong>No es una norma.</strong>", html, fixed = TRUE)
firmado <- grepl('<p class="linea"><span class="insignia">[^<]*</span>[^<]*(Ministerio de Educación|Junta Nacional de Jardines Infantiles)</p>', html)
cat("normas: ", sum(de_norma), " | orientan: ", sum(orientan), " | dicen «No es una norma» y quién las publica: ",
    sum(orientan & rotulo & firmado), " | normas que lo dicen: ", sum(de_norma & rotulo), "\n", sep = "")

# 5. Cada aviso declarado en la curaduría se ve en su página, y los de un artículo, antes de
# su texto.
curadas <- leer("20_insumos/curaduria/metadatos_curados.json")[["normas"]]
sin_etiquetas <- function(x) gsub("&amp;", "&", gsub("\\s+", " ", gsub("<[^>]+>", "", x)))
declarados <- 0L; vistos <- 0L
for (s in names(curadas)) {
  h <- html[[paste0(s, ".html")]]; a <- curadas[[s]][["avisos_articulos"]]
  for (k in names(a)) {
    declarados <- declarados + 1L
    # Desde su encabezado hasta el siguiente.
    trozo <- sub('(?s)^.*?<h2[^>]*id="', "", sub(paste0('(?s)^.*?(?=<h2[^>]*id="', k, '")'), "", h, perl = TRUE), perl = TRUE)
    trozo <- sub("(?s)<h2.*$", "", trozo, perl = TRUE)
    quiere <- paste0(a[[k]][["rotulo"]], ". ", a[[k]][["texto"]])
    bien <- grepl(quiere, sin_etiquetas(trozo), fixed = TRUE) && startsWith(trozo, paste0(k, '"'))
    vistos <- vistos + bien
    if (!bien) cat("aviso | ", s, " | ", k, "\n", sep = "")
  }
}
cat("avisos de un artículo o una página: ", declarados, " | a la vista en su lugar: ", vistos, "\n", sep = "")

# 6. Los artículos que cambiaron a otra norma, la llevan con enlace si está aquí.
lineas <- unlist(lapply(html, function(h) calces('(?s)<p class="linea"[^>]*>Este artículo cambió otra norma[.].*?</p>', h)))
cat("artículos que cambiaron otra norma: ", length(lineas), " | con enlace: ", sum(grepl("<a href=", lineas, fixed = TRUE)),
    " | leyes: ", length(unique(sub("[.]html.*$", "", names(lineas)))), "\n", sep = "")

# 7. Lo que no entra al repositorio: nada de los protocolos de JUNJI salvo su índice, y ni una
# letra en las páginas que se dejaron en blanco.
junji <- sum(grepl("junji", c(list.files("20_insumos", recursive = TRUE), list.files(file.path(SITIO, "pdf"))), ignore.case = TRUE))
paec <- "20_insumos/normativa/orientacion_desregulacion_autismo.pdf"
blancas <- if (file.exists(paec)) nchar(gsub("\\s", "", paste(pdftools::pdf_text(paec)[c(2:4, 51:62)], collapse = ""))) else NA
fichas <- vapply(list.files("40_salidas/datos/normas", "junji", full.names = TRUE), function(f)
  sum(nchar(vapply(leer(f)[["articulos"]], function(a) a[["texto"]], ""))), 1)
cat("archivos de los protocolos de JUNJI: ", junji, " | letras en sus fichas: ", paste(fichas, collapse = " y "),
    " | letras en las páginas en blanco: ", blancas, "\n", sep = "")

# 8. Las transcripciones lo dicen arriba y en cada página.
transcritas <- names(html)[grepl("<strong>Transcripción sin revisar.</strong>", html, fixed = TRUE) & de_norma]
por_pagina <- vapply(transcritas, function(f) length(calces('data-pagefind-ignore(?:="")?>Transcripción sin revisar</p>', html[[f]])) ==
                       length(calces('<div class="transcripcion" id="', html[[f]])), NA)
cat("transcripciones sin revisar: ", length(transcritas), " | que lo dicen en todas sus páginas: ", sum(por_pagina), "\n", sep = "")

# 9. El texto de cada artículo o página, tal como quedó en el HTML, es el de los datos, letra
# por letra. Los datos se comparan con los PDF en 50_fiel_al_pdf.R.
con_letras <- function(x) {
  for (e in list(c("&lt;", "<"), c("&gt;", ">"), c("&quot;", '"'), c("&#39;", "'"), c("&nbsp;", " "), c("&amp;", "&"))) x <- gsub(e[1], e[2], x, fixed = TRUE)
  gsub("[[:space:]\u{00A0}]+", "", x)
}
textos <- 0L; iguales <- 0L
for (f in list.files("40_salidas/datos/normas", "[.]json$", full.names = TRUE)) {
  s <- sub("[.]json$", "", basename(f)); h <- html[[paste0(s, ".html")]]
  # Lo que el sitio agrega dentro del recuadro de un artículo: su aviso y sus líneas.
  h <- gsub('(?s)<div class="aviso".*?</div>|<p class="linea"[^>]*>.*?</p>', "", h, perl = TRUE)
  cuerpos <- calces('(?s)<div class="(articulo|transcripcion)" id="cuerpo-[^"]+">.*?</div>', h)
  sale <- setNames(con_letras(gsub("<[^>]+>", "", cuerpos)), parte('id="cuerpo-([^"]+)"', paste(cuerpos, collapse = "")))
  for (a in Filter(function(a) !isTRUE(a[["servicio_local"]][["solo"]]), leer(f)[["articulos"]])) {
    textos <- textos + 1L; bien <- identical(unname(sale[a[["id"]]]), con_letras(a[["texto"]]))
    iguales <- iguales + bien; if (!bien) cat("texto | ", s, " | ", a[["id"]], "\n", sep = "")
  }
}
cat("textos de artículo o página: ", textos, " | iguales a los de los datos: ", iguales, "\n", sep = "")
quit(status = as.integer(textos != iguales || perdidas > 0L || rotos > 0L || completos != length(temas) || sum(orientan) != sum(orientan & rotulo & firmado) ||
                           any(de_norma & rotulo) || vistos != declarados || junji > 0L || !identical(as.integer(blancas), 0L) || !all(por_pagina)))
