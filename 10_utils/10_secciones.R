# =============================================================================
# 10_secciones.R - lectura de una circular larga o una orientación por sus secciones
# -----------------------------------------------------------------------------
# Una ley se corta por sus artículos y un dictamen por sus títulos numerados. Una circular
# de 40 páginas o una orientación no traen una forma que un patrón reconozca sin
# equivocarse, y sin cortes quedan como un solo bloque que nadie puede citar. Sus secciones
# las declara el equipo en 20_insumos/curaduria/secciones_documentos.json: la página y el
# título, tal como los trae el PDF. Ningún script escribe ese archivo. Si un título no está
# en su página, o una tabla no calza, la corrida se detiene.
#
# De esos documentos, y solo de esos, cambia además:
#   - la llamada a una nota va en números pequeños, arriba, como en el PDF. Escrita igual que
#     el resto, «N° 57» con la nota 50 se leía «N° 5750»;
#   - las notas al pie van al final de la sección que las llama, cada una en su párrafo;
#   - una tabla declarada se lee celda por celda. Leída por líneas, mezcla las columnas;
#   - un párrafo nuevo se reconoce también por su viñeta y, si el documento no deja una línea
#     en blanco entre ellos (`parrafos_seguidos`), porque el anterior termina antes del margen.
# No se agrega ni se quita una palabra: lo comprueba tests/probar_secciones.R.
# Lo usan 30 (la huella), 31 (la lectura) y 32 (el corte).
# Creado: 2027-01-02 (encargo 20270102_circulares_y_orientaciones)
# =============================================================================

RUTA_SECCIONES <- ruta_insumos("curaduria", "secciones_documentos.json")

leer_secciones <- function(ruta = RUTA_SECCIONES) {
  if (!fs::file_exists(ruta)) return(list())
  jsonlite::fromJSON(ruta, simplifyVector = FALSE)[["documentos"]]
}

reparar_seccion <- function(slug, ...) stop(sprintf("Secciones, '%s': %s", slug, sprintf(...)), call. = FALSE)

# Lo que declara un documento, completo y sin repetir.
revisar_secciones <- function(declarado, slug) {
  sobra <- setdiff(names(declarado), c("pies", "notas", "notas_siguen", "llamadas", "tablas", "parrafos_seguidos",
                                       "encabezado_transcrito", "secciones"))
  if (length(sobra) > 0L) reparar_seccion(slug, "no se reconoce el campo '%s'.", sobra[1])
  s <- declarado[["secciones"]]
  if (length(s) == 0L) reparar_seccion(slug, "no declara ninguna sección.")
  for (x in s) {
    faltan <- setdiff(c("id", "pagina", "titulo", "etiqueta"), names(x))
    if (length(faltan) > 0L) reparar_seccion(slug, "a una sección le falta `%s`.", faltan[1])
    if (!grepl("^[a-z0-9]+(-[a-z0-9]+)*$", x[["id"]]))
      reparar_seccion(slug, "el `id` '%s' lleva solo minúsculas, números y guiones.", x[["id"]])
  }
  ids <- vapply(s, function(x) x[["id"]], character(1))
  repetido <- anyDuplicated(c("preambulo", ids))
  if (repetido > 0L) reparar_seccion(slug, "el `id` '%s' está repetido.", c("preambulo", ids)[repetido])
  if (is.unsorted(vapply(s, function(x) as.integer(x[["pagina"]]), integer(1))))
    reparar_seccion(slug, "las secciones no van en el orden de sus páginas.")
  invisible(declarado)
}

# ---- Marca de una sección ----------------------------------------------------
# Viaja en el texto intermedio, al comienzo de su párrafo, y 32 la quita.
marca_seccion <- function(id) sprintf("[[seccion:%s]] ", id)
REGEX_MARCA_SECCION <- "^\\[\\[seccion:([a-z0-9-]+)\\]\\] "

# Un título como lo trae el PDF, aunque ahí venga partido en dos líneas.
literal_flexible <- function(x) paste(vapply(strsplit(trimws(x), "\\s+")[[1]], function(p)
  gsub("([][.|()\\\\^{}+$*?])", "\\\\\\1", p, perl = TRUE), character(1)), collapse = "\\s+")

# ---- Una página ---------------------------------------------------------------
lineas_de <- function(x) strsplit(x, "\n", fixed = TRUE)[[1]]
unir_lineas <- function(x) paste(x, collapse = "\n")
sin_espacios <- function(x) gsub("[[:space:]]+", "", x)
limpiar_texto <- function(x) stringi::stri_trans_nfc(gsub("\u200b", "", x, fixed = TRUE))
letras_de <- function(x) sort(strsplit(sin_espacios(paste(x, collapse = "")), "")[[1]])

# El número de la página, arriba o abajo, y los pies que declara el equipo. Solo en los
# extremos: una línea con un número suelto en medio es el número de una nota.
quitar_folio <- function(pagina, i, pies) {
  l <- lineas_de(pagina)
  l <- l[!gsub("\\s+", " ", trimws(l)) %in% unlist(pies)]
  for (k in 1:2) {
    escritas <- which(nzchar(trimws(l)))
    if (length(escritas) == 0L) break
    extremos <- range(escritas)
    fuera <- extremos[trimws(l[extremos]) == as.character(i)]
    if (length(fuera) > 0L) l <- l[-unique(fuera)]
  }
  unir_lineas(l)
}

# Las notas al pie van al final de la página y siguen una sola cuenta en todo el documento:
# la 7, la 8, la 9. Por eso se reconocen sin mirar el tamaño de la letra. Devuelve cada
# página sin sus notas, y las notas aparte, cada una con su número. Si son otras que las
# `notas` declaradas, se detiene. `notas_siguen` dice dónde empieza lo que falta de una nota
# que no cupo en la página anterior.
apartar_notas <- function(paginas, cuantas, siguen, slug) {
  cuerpo <- paginas; notas <- rep(list(character(0)), length(paginas)); sigue <- 1L
  abre <- function(l, n) grep(sprintf("^\\s*%d(?:\\s*$|\\s+[^\\s.,)°º])", n), l, perl = TRUE)
  juntar <- function(l) gsub("\\s+", " ", trimws(paste(l[nzchar(trimws(l))], collapse = " ")))
  for (i in seq_along(paginas)) {
    l <- lineas_de(paginas[i])
    inicios <- integer(0)
    repeat {
      donde <- abre(l, sigue)
      if (length(inicios) > 0L) donde <- donde[donde > max(inicios)]
      if (length(donde) == 0L) break
      # La primera de la página es la última línea que abre con ese número; las demás, la
      # primera que sigue.
      inicios <- c(inicios, if (length(inicios) == 0L) max(donde) else min(donde))
      sigue <- sigue + 1L
    }
    resto <- Filter(function(s) as.integer(s[["pagina"]]) == i, siguen)
    if (length(resto) == 1L) {
      r <- grep(paste0("^\\s*", literal_flexible(resto[[1]][["desde"]])), l, perl = TRUE)
      if (length(r) != 1L || length(notas[[i - 1L]]) == 0L)
        reparar_seccion(slug, "`notas_siguen`: «%s» no abre una sola línea de la página %d.", resto[[1]][["desde"]], i)
      fin <- if (length(inicios) == 0L) length(l) else inicios[1] - 1L
      notas[[i - 1L]][length(notas[[i - 1L]])] <- paste(notas[[i - 1L]][length(notas[[i - 1L]])], juntar(l[r:fin]))
      cuerpo[i] <- unir_lineas(l[seq_len(r - 1L)])
    } else if (length(inicios) > 0L) cuerpo[i] <- unir_lineas(l[seq_len(inicios[1] - 1L)])
    if (length(inicios) == 0L) next
    fines <- c(inicios[-1] - 1L, length(l))
    notas[[i]] <- mapply(function(a, b) juntar(l[a:b]), inicios, fines)
  }
  if (sigue - 1L != as.integer(cuantas)) reparar_seccion(slug, "tiene %d notas al pie y declara %d en `notas`.", sigue - 1L, as.integer(cuantas))
  list(cuerpo = cuerpo, notas = notas)
}

# ---- Las llamadas a las notas --------------------------------------------------
# En el PDF son un número más pequeño que la palabra a la que van pegadas. Se buscan por su
# tamaño y se escriben con números altos, los mismos que se ven. Si el PDF las trae del mismo
# tamaño, el equipo las declara en `llamadas`: la página, la nota y las palabras que van antes.
ALTOS <- c("0123456789-", "\u2070\u00b9\u00b2\u00b3\u2074\u2075\u2076\u2077\u2078\u2079\u207b")
en_alto <- function(x) chartr(ALTOS[1], ALTOS[2], x)
sin_alto <- function(x) chartr(ALTOS[2], ALTOS[1], x)
CLASE_ALTOS <- "[\u2070\u00b9\u00b2\u00b3\u2074-\u2079\u207b]"
sin_llamada_final <- function(x) gsub(paste0(CLASE_ALTOS, "+$"), "", x, perl = TRUE)

llamadas_de <- function(ruta_pdf) {
  una <- function(p, i) {
    if (nrow(p) < 2L) return(NULL)
    a <- p[-nrow(p), ]; b <- p[-1, ]
    es <- grepl("^[0-9]{1,3}(-[0-9]{1,3})?$", b$text) & b$font_size < 0.9 * a$font_size &
      abs(b$x - a$x - a$width) <= 5 & abs(b$y - a$y) < a$height
    if (!any(es)) return(NULL)
    palabra <- limpiar_texto(a$text)
    antes <- c("", palabra)[seq_along(palabra)]
    data.frame(pagina = i, nota = b$text[es], tras = trimws(paste(antes[es], palabra[es])), corto = palabra[es])
  }
  d <- pdftools::pdf_data(ruta_pdf, font_info = TRUE)
  do.call(rbind, lapply(seq_along(d), function(i) una(d[[i]], i)))
}

# Cada llamada, una sola vez: con las dos palabras que la preceden o, si en esa lectura no van
# juntas, con la última.
poner_llamadas <- function(texto, llamadas, slug) {
  for (k in seq_len(NROW(llamadas))) {
    nota <- llamadas$nota[k]
    for (tras in unique(c(llamadas$tras[k], llamadas$corto[k]))) {
      m <- regexpr(paste0(literal_flexible(tras), "\\s?\\K", nota, "(?![0-9])"), texto, perl = TRUE)
      if (m != -1L) break
    }
    if (m == -1L) reparar_seccion(slug, "la llamada a la nota %s no está después de «%s» en la página %d.",
                                  nota, llamadas$tras[k], as.integer(llamadas$pagina[k]))
    regmatches(texto, m) <- en_alto(nota)
  }
  texto
}

# Las notas que llama un texto. «⁶⁵⁻⁶⁶» llama a las dos.
notas_que_llama <- function(x) {
  m <- unlist(regmatches(x, gregexpr(paste0(CLASE_ALTOS, "+"), x, perl = TRUE)))
  unlist(lapply(strsplit(sin_alto(m), "-", fixed = TRUE), function(n) seq(as.integer(n[1]), as.integer(n[length(n)]))))
}

# ---- Una tabla ----------------------------------------------------------------
# `entre` dice qué hay antes y después de la tabla en la lectura normal (null si abre o
# cierra la página), y `celdas`, la primera y la última línea en la lectura celda por
# celda. Las dos tienen que traer las mismas letras. `une` lista las líneas que siguen la
# celda anterior aunque empiecen con mayúscula.
CONECTORES <- "(?i)(?:^|\\s)(?:de|del|la|las|el|los|y|e|o|u|a|al|en|con|por|para|que|su|sus|un|una|se)$"
celdas_en_parrafos <- function(l, une = NULL) {
  l <- trimws(l); l <- l[nzchar(l)]
  nueva <- c(TRUE, grepl("^[A-ZÁÉÍÓÚÑ0-9¿“•]", l[-1]) & !grepl(CONECTORES, l[-length(l)], perl = TRUE) &
               !grepl("[,(-]$", l[-length(l)]) & !l[-1] %in% unlist(une))
  vapply(split(l, cumsum(nueva)), paste, character(1), collapse = " ", USE.NAMES = FALSE)
}

# La lectura celda por celda a veces pega las palabras de una línea. Sus espacios salen de
# la lectura normal, donde esa línea está escrita con las mismas letras.
con_sus_espacios <- function(l, normal) vapply(l, function(x) {
  if (!grepl("[^\\s]{30}", x, perl = TRUE) || grepl("https?://", x)) return(x)
  letras <- gsub("([][.|()\\\\^{}+$*?])", "\\\\\\1", strsplit(sin_espacios(x), "")[[1]], perl = TRUE)
  m <- regmatches(normal, regexpr(paste(letras, collapse = "[ \\t]*"), normal, perl = TRUE))
  if (length(m) == 0L) x else gsub("\\s+", " ", trimws(m))
}, character(1), USE.NAMES = FALSE)

leer_tabla <- function(pagina, por_celdas, tabla, slug) {
  donde <- sprintf("la tabla de la página %d", as.integer(tabla[["pagina"]]))
  cortar <- function(x, patron, que) {
    m <- gregexpr(paste0("(?m)^[ \\t]*", literal_flexible(patron)), x, perl = TRUE)[[1]]
    if (length(m) != 1L || m == -1L) reparar_seccion(slug, "%s: «%s» no está una sola vez (%s).", donde, patron, que)
    c(m, m + attr(m, "match.length"))
  }
  antes <- tabla[["entre"]][[1]]; despues <- tabla[["entre"]][[2]]
  ini <- if (is.null(antes)) 1L else cortar(pagina, antes, "lo que va antes")[2]
  fin <- if (is.null(despues)) nchar(pagina) else cortar(pagina, despues, "lo que va después")[1] - 1L
  normal <- substr(pagina, ini, fin)
  l <- gsub("\\s+", " ", trimws(lineas_de(por_celdas)))
  a <- which(sin_alto(l) == tabla[["celdas"]][[1]]); z <- which(sin_alto(l) == tabla[["celdas"]][[2]])
  if (length(a) == 0L || length(z) == 0L || a[1] > max(z)) reparar_seccion(slug, "%s: no se encuentra su primera o su última línea.", donde)
  celdas <- l[a[1]:max(z)]
  if (!identical(letras_de(normal), letras_de(celdas)))
    reparar_seccion(slug, "%s: las dos lecturas no traen las mismas letras.", donde)
  paste0(substr(pagina, 1L, ini - 1L), "\n\n", paste(celdas_en_parrafos(con_sus_espacios(celdas, normal), tabla[["une"]]), collapse = "\n\n"), "\n\n",
         substr(pagina, fin + 1L, nchar(pagina)))
}

# ---- Los títulos ---------------------------------------------------------------
# Cada título abre su párrafo. Si ocupa su línea completa y la siguiente no sigue la frase,
# lo que viene es otro párrafo.
marcar_titulos <- function(pagina, secciones, slug) {
  desde <- 1L
  for (s in secciones) {
    resto <- substring(pagina, desde)
    m <- gregexpr(paste0("(?m)^[ \\t]*", literal_flexible(s[["titulo"]])), resto, perl = TRUE)[[1]]
    if (m[1] == -1L) reparar_seccion(slug, "el título «%s» no está en la página %d, o no está en ese orden.", s[["titulo"]], as.integer(s[["pagina"]]))
    ini <- desde + m[1] - 1L; fin <- ini + attr(m, "match.length")[1]
    sigue <- substring(pagina, fin)
    solo <- grepl("^[ \\t]*(?:\n(?!\\s*[a-záéíóúñ(])|$)", sigue, perl = TRUE)
    puesto <- paste0("\n\n", marca_seccion(s[["id"]]), gsub("\\s+", " ", trimws(substr(pagina, ini, fin - 1L))), if (solo) "\n\n")
    pagina <- paste0(substr(pagina, 1L, ini - 1L), puesto, sigue)
    desde <- ini + nchar(puesto)
  }
  pagina
}

# ---- Los párrafos ---------------------------------------------------------------
REGEX_VINETA <- "^\\s*(?:[•●▪◦]|-\\s)"
REGEX_LITERAL <- "^\\s*(?:\\([ivxl]+\\)|[a-zA-Z]\\)|[A-Z]\\.\\s|[0-9]{1,2}\\.\\s)"
parrafos_de_pagina <- function(pagina, seguidos) {
  l <- sub("[ \t]+$", "", lineas_de(pagina))
  margen <- max(c(0L, nchar(l)))
  previa <- sin_llamada_final(c("", l[-length(l)]))
  cierra <- grepl("[.:;][”\"»)]?$", previa)
  corta  <- nchar(previa) < margen - 12L
  nuevo <- !nzchar(trimws(previa)) | grepl(REGEX_VINETA, l, perl = TRUE) |
    (grepl(REGEX_LITERAL, l, perl = TRUE) & (cierra | grepl("(?:,|[[:space:]]y)$", previa, perl = TRUE))) |
    (isTRUE(seguidos) & cierra & corta & grepl("^\\s*[A-ZÁÉÍÓÚÑ¿“«\"]", l))
  escritas <- nzchar(trimws(l))
  bloques <- split(l[escritas], cumsum(nuevo)[escritas])
  bloques <- vapply(bloques, reflujo_bloque, character(1), USE.NAMES = FALSE)
  bloques[nzchar(bloques)]
}

# ---- El documento completo -----------------------------------------------------
# `paginas` ya viene sin lo que se repite arriba o abajo de cada una.
leer_por_secciones <- function(ruta_pdf, paginas, declarado, slug) {
  revisar_secciones(declarado, slug)
  paginas <- limpiar_texto(paginas)
  for (i in seq_along(paginas)) paginas[i] <- quitar_folio(paginas[i], i, declarado[["pies"]])
  aparte <- apartar_notas(paginas, declarado[["notas"]], declarado[["notas_siguen"]], slug)
  paginas <- aparte$cuerpo
  llamadas <- rbind(if (!is.null(ruta_pdf)) llamadas_de(ruta_pdf), do.call(rbind, lapply(declarado[["llamadas"]], function(x)
    data.frame(pagina = as.integer(x[["pagina"]]), nota = as.character(x[["nota"]]), tras = x[["tras"]], corto = x[["tras"]]))))
  de_pagina <- function(i) llamadas[llamadas$pagina == i, ]
  for (i in unique(llamadas$pagina)) paginas[i] <- poner_llamadas(paginas[i], de_pagina(i), slug)
  if (length(declarado[["tablas"]]) > 0L) {
    por_celdas <- limpiar_texto(pdftools::pdf_text(ruta_pdf, raw = TRUE))
    for (i in unique(vapply(declarado[["tablas"]], function(t) as.integer(t[["pagina"]]), integer(1))))
      por_celdas[i] <- poner_llamadas(por_celdas[i], de_pagina(i), slug)
    for (t in declarado[["tablas"]]) {
      i <- as.integer(t[["pagina"]])
      paginas[i] <- leer_tabla(paginas[i], por_celdas[i], t, slug)
    }
  }
  en_pagina <- vapply(declarado[["secciones"]], function(s) as.integer(s[["pagina"]]), integer(1))
  for (i in unique(en_pagina)) paginas[i] <- marcar_titulos(paginas[i], declarado[["secciones"]][en_pagina == i], slug)

  bloques <- character(0)
  for (i in seq_along(paginas)) {
    b <- parrafos_de_pagina(paginas[i], declarado[["parrafos_seguidos"]])
    if (length(b) == 0L) next
    # Un párrafo que sigue en la página siguiente se une. Después de «de la» sigue aunque venga
    # una mayúscula: «Constitución Política de la / República».
    ultimo <- if (length(bloques) == 0L) "" else sin_llamada_final(bloques[length(bloques)])
    if (nzchar(ultimo) && ((!grepl("[.:;!?”\"]$", ultimo) && grepl("^(?:[a-záéíóúüñ(]|N°)", b[1], perl = TRUE)) ||
                             grepl(CONECTORES, ultimo, perl = TRUE) && !grepl(REGEX_MARCA_SECCION, b[1], perl = TRUE))) {
      bloques[length(bloques)] <- paste(bloques[length(bloques)], b[1]); b <- b[-1]
    }
    bloques <- c(bloques, b)
  }
  # Cada nota, al final de la sección que la llama. La que nadie llama detiene la corrida: o le
  # falta declarar su llamada, o no es una nota.
  seccion <- cumsum(grepl(REGEX_MARCA_SECCION, bloques, perl = TRUE))
  llama <- lapply(split(bloques, seccion), notas_que_llama)
  notas <- unlist(aparte$notas)
  donde <- vapply(seq_along(notas), function(n) c(names(llama)[vapply(llama, function(x) n %in% x, logical(1))], "")[1], character(1))
  if (any(donde == "")) reparar_seccion(slug, "ninguna sección llama a la nota %d. Si el PDF la trae, va en `llamadas`.", which(donde == "")[1])
  bloques <- unlist(lapply(names(llama), function(s) c(bloques[seccion == as.integer(s)], notas[donde == s])))
  # Una dirección web partida en dos líneas es una sola: después de un guion, o si lo que
  # sigue trae un espacio escrito como «%20», que fuera de una dirección no se ve.
  gsub("(https?://[^ \n]*(?:[-/_]|[^ \n.,;:)](?= [^ \n]*%[0-9A-F]{2}))) (?=[a-z0-9])", "\\1", paste(bloques, collapse = "\n\n"), perl = TRUE)
}

# ---- El corte (32) --------------------------------------------------------------
segmentar_declaradas <- function(texto, declarado, slug) {
  bloques <- strsplit(texto, "\n\n", fixed = TRUE)[[1]]
  bloques <- bloques[nzchar(trimws(bloques))]
  m <- regmatches(bloques, regexec(REGEX_MARCA_SECCION, bloques, perl = TRUE))
  cortes <- which(lengths(m) > 0L)
  s <- declarado[["secciones"]]
  ids <- vapply(s, function(x) x[["id"]], character(1))
  if (!identical(vapply(m[cortes], `[`, character(1), 2L), ids))
    reparar_seccion(slug, "el texto leído no trae las secciones declaradas. Hay que leer de nuevo el documento.")
  bloques <- sub(REGEX_MARCA_SECCION, "", bloques, perl = TRUE)
  armar <- function(id, etiqueta, desde, hasta, transcrita) c(
    list(id = id, base = id, etiqueta = etiqueta, es_articulo = FALSE,
         texto = paste(bloques[desde:hasta], collapse = "\n\n")),
    if (isTRUE(transcrita)) list(transcrita = TRUE))
  fines <- c(cortes[-1] - 1L, length(bloques))
  c(if (cortes[1] > 1L) list(armar("preambulo", "Encabezado", 1L, cortes[1] - 1L, declarado[["encabezado_transcrito"]])),
    lapply(seq_along(s), function(k) armar(ids[k], s[[k]][["etiqueta"]], cortes[k], fines[k], s[[k]][["transcrita"]])))
}
