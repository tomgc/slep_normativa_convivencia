# =============================================================================
# 50_fiel_al_pdf.R - lo que se publica es lo que dicen los documentos oficiales.
# -----------------------------------------------------------------------------
# Tres comparaciones, sin usar el código del proyecto que lee los PDF:
#   1. Un documento digital nuevo, leído por secciones, contra su PDF, palabra por palabra y
#      por posición (pdf_data). Primero, sus notas al pie: `en su sección` cuenta las que el
#      PDF trae enteras y van al final de una sección que las llama. Después, cada sección
#      sin sus notas contra el PDF sin esas notas. `seguidos`: está entera y en el mismo
#      orden. `en otro orden`: está entera, y trae una tabla. Cuáles son ya se sabe:
#      50_en_otro_orden.txt. `ajenos`: tiene una palabra que el PDF no trae, o está en otro
#      orden sin estar en esa lista. Tiene que ser 0. `letras de más o de menos`: las letras
#      del PDF, sin lo que se repite arriba o abajo de sus páginas ni el número de página,
#      menos las publicadas. Tiene que ser 0.
#   2. Una transcripción nueva, página por página, contra su archivo de 20_insumos/ocr/, y
#      la del Dictamen 75, que viene en el PDF, contra sus letras. `distintas` tiene que ser
#      0. De la Circular 193 se compara además que cada página que ya estaba publicada diga
#      lo mismo que antes.
#   3. Las normas cuyo PDF es el mismo conservan su texto, letra por letra.
# Solo lee. Uso, desde la raíz del repositorio, donde <A> es esta carpeta:
#   Rscript --no-init-file <A>/50_fiel_al_pdf.R --desde=a3555d2 [--plantar]
# --plantar, en memoria: cambia una palabra de una sección, borra otra entera, cambia una
# página transcrita y una letra de una ley. Tiene que dar `ajenos: 2` (la que cambió, y la que
# sigue a la borrada, porque en el PDF quedan en medio las notas de esa), `letras de más o de
# menos: 2` (en dos documentos), `distintas: 1` y una norma con otro texto.
# Código: 0 si todo calza; 1 si no.
# =============================================================================
source("10_utils/10_locale.R")
asegurar_locale_utf8("50_fiel_al_pdf.R")
stopifnot(requireNamespace("pdftools", quietly = TRUE), requireNamespace("jsonlite", quietly = TRUE),
          requireNamespace("stringi", quietly = TRUE))
argumentos <- commandArgs(trailingOnly = TRUE)
desde   <- sub("^--desde=", "", grep("^--desde=", argumentos, value = TRUE))
plantar <- "--plantar" %in% argumentos
stopifnot(length(desde) == 1L)
NORMAS <- "40_salidas/datos/normas"
aqui <- dirname(sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE)))
en_otro_orden <- readLines(file.path(aqui, "50_en_otro_orden.txt"), encoding = "UTF-8")

# Las llamadas a una nota se publican con números altos; aquí se comparan como los demás.
ALTOS <- "\u{2070}\u{00B9}\u{00B2}\u{00B3}\u{2074}\u{2075}\u{2076}\u{2077}\u{2078}\u{2079}\u{207B}"
sin_alto <- function(x) chartr(ALTOS, "0123456789-", x)
# Sin espacios, guiones de corte ni caracteres que no se ven.
limpio <- function(x) gsub("[[:space:]\u{00A0}\u{00AD}\u{200B}-]+", "", sin_alto(stringi::stri_trans_nfc(x)))
pegado <- function(x) limpio(paste(x, collapse = ""))
pegar_cada <- function(x) if (length(x) == 0L) character(0) else vapply(x, limpio, "", USE.NAMES = FALSE)
letras <- function(x) table(strsplit(pegado(x), "")[[1]])
leer   <- function(texto) jsonlite::fromJSON(texto, simplifyVector = FALSE)
git_linea <- function(...) suppressWarnings(system2("git", c(...), stdout = TRUE, stderr = FALSE))
ruta_pdf <- function(s) file.path("20_insumos/normativa", paste0(s, ".pdf"))
slugs  <- sub("[.]json$", "", list.files(NORMAS, "[.]json$"))
normas <- lapply(setNames(slugs, slugs), function(s) leer(file.path(NORMAS, paste0(s, ".json"))))
antes  <- function(s) {
  t <- git_linea("show", paste0(desde, ":", NORMAS, "/", s, ".json"))
  if (length(t) == 0L) NULL else leer(paste(t, collapse = "\n"))
}
con_pdf <- slugs[file.exists(ruta_pdf(slugs))]
mismo_pdf <- vapply(con_pdf, function(s) identical(
  as.character(git_linea("rev-parse", "--verify", "--quiet", paste0(desde, ":", ruta_pdf(s)))),
  as.character(git_linea("hash-object", ruta_pdf(s)))), NA)
nuevos <- con_pdf[!mismo_pdf]
es_ocr <- vapply(nuevos, function(s) identical(normas[[s]][["origen_texto"]], "ocr_pendiente_revision"), NA)

# Las palabras de cada página, sin su marco: lo que se repite a la misma altura en tres o más
# páginas o está en los `pies` que declara el equipo, arriba o abajo, y el número de página.
palabras_sin_marco <- function(ruta, pies) {
  p <- pdftools::pdf_data(ruta); alto_pagina <- pdftools::pdf_pagesize(ruta)$height
  filas <- lapply(seq_along(p), function(i) {
    d <- p[[i]]; if (nrow(d) == 0L) return(NULL)
    alto <- round(d$y)
    data.frame(pagina = i, y = alto, orden = seq_len(nrow(d)), texto = d$text)
  })
  d <- do.call(rbind, filas)
  renglon <- interaction(d$pagina, d$y, drop = TRUE)
  dice <- tapply(d$texto, renglon, paste, collapse = " ")
  d$renglon <- gsub("[0-9]+", "#", unname(dice[as.character(renglon)]))
  d$solo    <- unname(dice[as.character(renglon)])
  marco <- unique(d[, c("pagina", "y", "renglon")])
  veces <- table(paste(marco$y, marco$renglon))
  al_borde <- d$y < 100 | d$y > alto_pagina[d$pagina] - 70
  repetido <- al_borde & (veces[paste(d$y, d$renglon)] >= 3L & nchar(d$renglon) > 3L |
                            vapply(pegar_cada(d$solo), function(x) any(grepl(x, pegar_cada(pies), fixed = TRUE)), NA))
  quedan <- d[!repetido, ]
  # El número de página, abajo; si no está abajo, arriba. Uno solo por página: en la misma
  # altura puede haber una llamada a una nota con el mismo número.
  arriba <- tapply(quedan$y, quedan$pagina, min); abajo <- tapply(quedan$y, quedan$pagina, max)
  p <- as.character(quedan$pagina); es_numero <- quedan$solo == p
  folio_abajo <- es_numero & quedan$y == abajo[p]
  folio <- folio_abajo | es_numero & quedan$y == arriba[p] & !p %in% p[folio_abajo]
  quedan$texto[!folio]
}

# Quita una nota del texto seguido del PDF. Si siguió en la página siguiente, son dos trozos;
# si su número va a otra altura, está cerca y solo. NULL si el PDF no la trae.
sin_trozo <- function(x, desde, largo) paste0(substr(x, 1L, desde - 1L), substr(x, desde + largo, nchar(x)))
quitar_nota <- function(seguido, nota) {
  p <- strsplit(nota, "[[:space:]]+")[[1]]; n <- length(p)
  for (k in rev(seq_len(n))) {
    a <- pegado(p[seq_len(k)]); b <- pegado(p[-seq_len(k)])
    if (k > 1L && (nchar(a) <= 20L && k < n)) next
    if (k == 1L) {
      en_b <- regexpr(b, seguido, fixed = TRUE)
      numeros <- gregexpr(sprintf("(?<![0-9])%s(?![0-9])", a), seguido, perl = TRUE)[[1]]
      if (en_b == -1L || numeros[1] == -1L) return(NULL)
      # Cerca hay dos: la llamada, en el cuerpo, y el número de la nota, que va más abajo.
      cual <- max(numeros[abs(numeros - en_b) == min(abs(numeros - en_b)) | abs(numeros - en_b) < 3000L])
      return(if (cual > en_b) sin_trozo(sin_trozo(seguido, cual, nchar(a)), en_b, nchar(b))
             else sin_trozo(sin_trozo(seguido, en_b, nchar(b)), cual, nchar(a)))
    }
    en_a <- regexpr(a, seguido, fixed = TRUE)
    if (en_a == -1L) next
    queda <- sin_trozo(seguido, en_a, nchar(a))
    if (!nzchar(b)) return(queda)
    en_b <- regexpr(b, queda, fixed = TRUE)
    if (en_b != -1L) return(sin_trozo(queda, en_b, nchar(b)))
  }
  NULL
}

# ---- 1. Los digitales nuevos ---------------------------------------------------
cuenta <- c(seguidos = 0L, orden = 0L, ajenos = 0L); descuadre <- 0L; notas <- 0L; en_su_seccion <- 0L
digitales <- nuevos[!es_ocr]
SECCIONES <- if (length(digitales) == 0L) list() else
  leer(paste(readLines("20_insumos/curaduria/secciones_documentos.json", encoding = "UTF-8"), collapse = "\n"))[["documentos"]]
for (s in digitales) {
  arts <- normas[[s]][["articulos"]]
  if (plantar && s == digitales[1]) arts[[2]]$texto <- sub("la ", "lacra ", arts[[2]]$texto, fixed = TRUE)
  if (plantar && s == digitales[2]) arts <- arts[-3L]
  palabras <- palabras_sin_marco(ruta_pdf(s), unlist(SECCIONES[[s]][["pies"]]))
  seguido <- pegado(palabras); todo <- pegado(unlist(lapply(pdftools::pdf_data(ruta_pdf(s)), function(p) p$text)))
  # De cada sección, las notas que llama: las que dicen sus números altos.
  partes <- lapply(arts, function(a) {
    altos <- regmatches(a$texto, gregexpr(paste0("[", ALTOS, "]+"), a$texto, perl = TRUE))[[1]]
    llama <- unlist(lapply(strsplit(sin_alto(altos), "-", fixed = TRUE), function(n) seq(as.integer(n[1]), as.integer(n[length(n)]))))
    b <- strsplit(a$texto, "\n\n", fixed = TRUE)[[1]]; k <- length(llama)
    list(cuerpo = paste(head(b, length(b) - k), collapse = " "), notas = tail(b, k), llama = llama)
  })
  for (x in partes) for (k in seq_along(x$notas)) {
    notas <- notas + 1L; sin_ella <- quitar_nota(seguido, x$notas[k])
    bien <- !is.null(sin_ella) && grepl(sprintf("^%d\\b", x$llama[k]), x$notas[k])
    if (bien) { en_su_seccion <- en_su_seccion + 1L; seguido <- sin_ella } else
      cat("nota | ", s, " | ", substr(x$notas[k], 1L, 60L), "\n", sep = "")
  }
  for (i in seq_along(arts)) {
    a <- arts[[i]]; cuerpo <- partes[[i]]$cuerpo
    clase <- if (grepl(pegado(cuerpo), seguido, fixed = TRUE)) "seguidos" else {
      piezas <- limpio(strsplit(cuerpo, "[[:space:]]+")[[1]])
      if (all(vapply(unique(piezas[nzchar(piezas)]), grepl, NA, x = todo, fixed = TRUE)) &&
          (paste(s, a$id, sep = " | ") %in% en_otro_orden || "--ordenes" %in% argumentos)) "orden" else "ajenos"
    }
    cuenta[clase] <- cuenta[clase] + 1L
    if (clase == "orden" && "--ordenes" %in% argumentos) cat(s, " | ", a$id, "\n", sep = "")
    if (clase == "ajenos") cat("ajeno | ", s, " | ", a$id, "\n", sep = "")
  }
  hay <- letras(palabras); sale <- letras(vapply(arts, function(a) a$texto, ""))
  todas <- union(names(hay), names(sale))
  dif <- ifelse(todas %in% names(hay), hay[todas], 0L) - ifelse(todas %in% names(sale), sale[todas], 0L)
  if (any(dif != 0L)) {
    descuadre <- descuadre + 1L
    cat("letras | ", s, " | sobran en el PDF ", sum(dif[dif > 0]), " | sobran en el sitio ", -sum(dif[dif < 0]), "\n", sep = "")
  }
}

# ---- 2. Las transcripciones nuevas ----------------------------------------------
paginas <- 0L; distintas <- 0L
for (s in nuevos[es_ocr]) {
  arts <- normas[[s]][["articulos"]]
  if (plantar && s == nuevos[es_ocr][1]) arts[[1]]$texto <- paste(arts[[1]]$texto, "de más")
  carpeta <- file.path("20_insumos/ocr", s)
  paginas <- paginas + length(arts)
  if (dir.exists(carpeta)) {
    archivos <- sort(list.files(carpeta, full.names = TRUE))
    iguales <- length(archivos) == length(arts) && length(arts) == pdftools::pdf_info(ruta_pdf(s))$pages
    bien <- if (!iguales) FALSE else mapply(function(f, a) identical(paste(readLines(f, encoding = "UTF-8", warn = FALSE), collapse = "\n"), a$texto), archivos, arts)
  } else {
    bien <- mapply(function(p, a) all(letras(a$texto)[names(letras(a$texto))] <= letras(p)[names(letras(a$texto))]),
                   pdftools::pdf_text(ruta_pdf(s)), arts)
  }
  viejas <- antes(s)
  if (!is.null(viejas)) {
    hoy <- setNames(lapply(arts, function(a) a$texto), vapply(arts, function(a) a$id, ""))
    bien <- c(bien, vapply(viejas[["articulos"]], function(a) identical(hoy[[a$id]], a$texto), NA))
  }
  distintas <- distintas + sum(!bien)
  if (any(!bien)) cat("página | ", s, " | ", sum(!bien), " distintas\n", sep = "")
}

# ---- 3. Lo que no tenía que cambiar ----------------------------------------------
igual <- vapply(names(mismo_pdf)[mismo_pdf], function(s) {
  hoy <- lapply(normas[[s]][["articulos"]], function(a) a$texto)
  if (plantar && s == "ley_21545_tea") hoy[[1]] <- paste0(hoy[[1]], "x")
  ok <- identical(pegado(lapply(antes(s)[["articulos"]], function(a) a$texto)), pegado(hoy))
  if (!ok) cat("cambió | ", s, "\n", sep = "")
  ok
}, NA)

cat("digitales: ", length(digitales), " | secciones: ", sum(cuenta), " | seguidos: ", cuenta[["seguidos"]],
    " | en otro orden: ", cuenta[["orden"]], " | ajenos: ", cuenta[["ajenos"]], " | letras de más o de menos: ", descuadre,
    " | notas: ", notas, " | en su sección: ", en_su_seccion,
    " || transcritos: ", sum(es_ocr), " | páginas: ", paginas, " | distintas: ", distintas,
    " || mismo PDF: ", sum(mismo_pdf), " | mismo texto: ", sum(igual), "\n", sep = "")
quit(status = as.integer(cuenta[["ajenos"]] > 0L || descuadre > 0L || notas != en_su_seccion || distintas > 0L || !all(igual)))
