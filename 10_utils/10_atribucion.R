# =============================================================================
# 10_atribucion.R - de qué norma es cada artículo transcrito dentro de una ley
# -----------------------------------------------------------------------------
# Una ley que modifica a otra transcribe los artículos nuevos: la Ley 21.809 trae el
# artículo 16 B, pero ese artículo es de la Ley General de Educación y así se cita. Aquí
# se reconoce cuáles son ajenos, a qué norma pertenecen y si lo que esta ley escribió
# sigue siendo lo que rige. El nombre del artículo pasa a decirlo.
# No toca el texto ni los identificadores.
# Lo usa 32_segmentar_articulos.R y lo prueba tests/probar_atribucion.R.
# Creado: 2027-01-01 (encargo 20270101_leyes_bien_leidas)
# =============================================================================

# ---- Cuáles son ajenos -------------------------------------------------------
# Los artículos de la propia ley van uno detrás de otro: 1, 2, 3. Un artículo transcrito
# rompe esa cuenta, o abre con comillas. El primero de la ley también abre con comillas
# («Proyecto de ley: "Artículo 1.-»), y por eso no se mira. Devuelve, para cada segmento,
# el lugar del artículo propio que lo trae, o NA si no es ajeno.
REGEX_ABRE_COMILLAS <- "^[ \t]*[\"\u201c\u00ab]"

articulos_ajenos <- function(articulos) {
  trae <- rep(NA_integer_, length(articulos))
  ultimo <- 0L; propio <- NA_integer_
  for (i in seq_along(articulos)) {
    a <- articulos[[i]]
    if (!isTRUE(a[["es_articulo"]])) next
    m <- regmatches(a[["texto"]], regexec(REGEX_ENCABEZADO_ARTICULO, a[["texto"]], perl = TRUE))[[1]]
    if (length(m) == 0L) next
    numero <- if (grepl("^[0-9]+$", m[2])) as.integer(m[2]) else numero_de_ordinal(m[2])
    comillas <- grepl(REGEX_ABRE_COMILLAS, a[["texto"]], perl = TRUE)
    # Los transitorios de la ley vuelven a contar desde 1 y no transcriben a nadie.
    transitorio <- grepl("transitori", a[["etiqueta"]], ignore.case = TRUE)
    sigue <- is.na(numero) || numero == ultimo + 1L || (numero == ultimo && nzchar(m[3]))
    if (is.na(propio) || transitorio || (sigue && !comillas)) {
      propio <- i
      if (!is.na(numero) && !transitorio) ultimo <- numero
    } else {
      trae[i] <- propio
    }
  }
  trae
}

# ---- Hasta dónde llega lo transcrito -----------------------------------------
# Después del artículo ajeno, y antes del encabezado que sigue, la ley continúa con lo suyo:
# «4) Modifícase el artículo 5º en el siguiente sentido». Lo transcrito termina en la comilla
# que cierra, al final de un párrafo. Devuelve los dos trozos; `sigue` es NULL si no hay nada
# después, o si las comillas se cierran en un artículo siguiente.
REGEX_CIERRA_COMILLAS <- "[\"\u201d\u00bb]\\s*[.;,]+[\"\u201d\u00bb.;,]*(?=\n\n)"

partes_ajeno <- function(texto) {
  cierre <- regexpr(REGEX_CIERRA_COMILLAS, texto, perl = TRUE)
  if (cierre == -1L) return(list(transcrito = texto, sigue = NULL))
  fin <- cierre + attr(cierre, "match.length") - 1L
  list(transcrito = substr(texto, 1L, fin), sigue = trimws(substring(texto, fin + 1L)))
}

# ---- A qué norma pertenecen --------------------------------------------------
# La que nombra primero el artículo propio: «Introdúcense las siguientes modificaciones en
# la ley N° 20.529». Si está en el sitio, se devuelve su slug y el nombre con que se la
# conoce aquí; si no, su nombre tal como lo escribe la ley.
REGEX_NORMA_NOMBRADA <- paste0(
  "(?:(?i:ley|decreto con fuerza de ley|decreto ley)\\s*(?i:n\\s*[\u00b0\u00ba]|n[\u00fau]mero)\\s*[0-9]+(?:\\.[0-9]{3})*",
  "|C[o\u00f3]digo(?:\\s+(?:de(?:l)?\\s+)?[A-Z\u00c1\u00c9\u00cd\u00d3\u00da][a-z\u00e1\u00e9\u00ed\u00f3\u00fa]+)+)")

norma_modificada <- function(texto, formas, nombres) {
  pos <- regexpr(REGEX_NORMA_NOMBRADA, texto, perl = TRUE)
  primera <- if (pos[1] == -1L) Inf else as.integer(pos)
  desde <- vapply(formas, function(f) {
    cita <- cita_de(texto, f)
    if (is.null(cita) || !cita$aceptada) Inf else cita$desde
  }, numeric(1))
  literal <- if (is.finite(primera)) gsub("\\s+", " ", regmatches(texto, pos))
  # «en el decreto con fuerza de ley N° 2, del Ministerio de Educación [...] ley N° 20.370»:
  # el primer número lo comparten dos normas del sitio y no trae su año. Dice cuál es la
  # primera mención inequívoca de una de las dos.
  comparten <- !is.null(literal) & vapply(formas, function(f)
    isTRUE(f$homonima) && grepl(f$numero, literal, perl = TRUE), logical(1))
  vale <- desde <= primera | (comparten & desde <= primera + 400)
  if (any(vale & is.finite(desde))) {
    s <- names(formas)[vale][which.min(desde[vale])]
    return(list(slug = s, nombre = nombres[[s]]))
  }
  if (is.null(literal)) return(NULL)
  numero <- sub("^.*?([0-9][0-9.]*)$", "\\1", literal, perl = TRUE)
  nombre <- if (identical(numero, literal)) literal else paste(
    if (grepl("fuerza", literal, ignore.case = TRUE)) "Decreto con Fuerza de Ley"
    else if (grepl("^decreto", literal, ignore.case = TRUE)) "Decreto Ley" else "Ley",
    formatear_numero(gsub(".", "", numero, fixed = TRUE)))
  list(slug = NULL, nombre = nombre)
}

# Lo que la ley ordena hacer con el artículo que transcribe, leído en la última orden que
# viene antes: «Reemplázase el artículo 16 B por el siguiente:».
VERBOS_LEY <- c(
  reemplaza = "(?i)(?:reempl[a\u00e1]za(?:se|nse)|sustit[u\u00fa]ye(?:se|nse))",
  agrega    = "(?i)(?:agr[e\u00e9]ga(?:se|nse)|incorp[o\u00f3]ra(?:se|nse)|introd[u\u00fa]ce(?:se|nse)|interc[a\u00e1]la(?:se|nse))")

que_ordena <- function(antes) {
  donde <- vapply(VERBOS_LEY, function(v) max(gregexpr(v, antes, perl = TRUE)[[1]]), integer(1))
  if (max(donde) == -1L) return(NULL)
  orden <- substr(antes, max(donde), max(donde) + 200L)
  # Si cambia un solo inciso, el artículo no es nuevo.
  if (grepl("\\binciso", orden, ignore.case = TRUE)) "modifica" else names(which.max(donde))
}

# ---- Lo que un artículo propio le cambió a otra norma -------------------------
# «Artículo 1.- Introdúcense las siguientes modificaciones en la ley N° 20.370»: su texto es
# el que se dictó ese día, y pudo cambiar después. Se reconoce por cómo empieza, a veces tras
# un título («Modificaciones al Código Civil.»), y devuelve la norma que cambió.
# Una ley que deroga otra completa no cuenta: no dejó nada que leer en ella. Y «la ley N°
# 19.070 [...], cuyo texto refundido fue fijado por el decreto con fuerza de ley N° 1, de
# 1996» es el Estatuto Docente, que está en el sitio con el número del refundido.
REGEX_CAMBIA_A_OTRA <- paste0(
  "(?i)\\b(?:introd[u\u00fa]ce|modif[i\u00ed]ca|efect[u\u00fa]a|reempl[a\u00e1]za|sustit[u\u00fa]ye|agr[e\u00e9]ga",
  "|incorp[o\u00f3]ra|der[o\u00f3]ga|interc[a\u00e1]la|supr[i\u00ed]me|elim[i\u00ed]na)n?se\\b")
REGEX_DEROGA_COMPLETA <- "(?i)^der[o\u00f3]gan?se (?:la|el|las|los) (?:ley|decreto)"
REGEX_REFUNDIDO <- "(?i)cuyo texto refundido[^.:;]{0,80}N[\u00b0\u00ba] ?[0-9.]+,? de [0-9]{4}"

cambia_a_otra <- function(texto, formas, nombres) {
  # El nombre del artículo («Artículo único.-») no cuenta para el lugar donde empieza.
  plano <- gsub("\\s+", " ", texto)
  pos <- regexpr(REGEX_CAMBIA_A_OTRA, plano, perl = TRUE)
  if (pos == -1L || pos > 120L) return(NULL)
  orden <- substr(plano, pos, pos + 260L)
  if (grepl(REGEX_DEROGA_COMPLETA, orden, perl = TRUE)) return(NULL)
  otra <- norma_modificada(orden, formas, nombres)
  if (is.null(otra) || !is.null(otra$slug)) return(otra)
  # Hay un «Decreto con Fuerza de Ley 1» por ministerio y por año: sin eso no dice cuál es.
  if (startsWith(otra$nombre, "Decreto con Fuerza")) {
    m <- regmatches(orden, regexec("N[\u00b0\u00ba] ?[0-9.]+(, de [0-9]{4}(?:, del Ministerio de [^,.;:]+)?)", orden, perl = TRUE))[[1]]
    if (length(m) == 2L) otra$nombre <- paste0(otra$nombre, m[2])
  }
  refundido <- regmatches(plano, regexpr(REGEX_REFUNDIDO, plano, perl = TRUE))
  vigente <- if (length(refundido) == 1L && regexpr(REGEX_REFUNDIDO, plano, perl = TRUE) < pos + 400L)
    norma_modificada(refundido, formas, nombres)
  if (is.null(vigente$slug)) otra else vigente
}

# ---- Todo junto --------------------------------------------------------------
sin_grado <- function(x) gsub("[\u00b0\u00ba]", "", x)
# «Artículo 16 B» + «Ley General de Educación»: «... de la Ley...», «... del Código...».
articulo_de <- function(etiqueta, nombre)
  paste(etiqueta, if (grepl("^Ley", nombre)) "de la" else "del", nombre)

atribuir <- function(normas) {
  slugs <- vapply(normas, function(n) n[["slug"]], character(1))
  nombres <- setNames(vapply(normas, nombre_corto, character(1)), slugs)
  formas <- formas_de_cita(normas)
  lapply(normas, function(n) {
    # Un texto refundido o un código no transcriben a otros: solo las leyes.
    if (!identical(n[["tipo"]], "ley")) return(n)
    arts <- n[["articulos"]]
    trae <- articulos_ajenos(arts)
    for (i in which(is.na(trae) & vapply(arts, function(a) isTRUE(a[["es_articulo"]]), logical(1)))) {
      otra <- cambia_a_otra(arts[[i]][["texto"]], formas[setdiff(names(formas), n[["slug"]])], nombres)
      if (!is.null(otra)) arts[[i]][["cambio_a"]] <- Filter(Negate(is.null), list(norma = otra$nombre, slug = otra$slug))
    }
    ordena <- NULL
    for (i in which(!is.na(trae))) {
      propio <- arts[[trae[i]]]
      destino <- norma_modificada(propio[["texto"]], formas[setdiff(names(formas), n[["slug"]])], nombres)
      if (is.null(destino)) next
      # «Agréganse los siguientes artículos 16 J y 16 K»: el segundo no trae su orden, y
      # vale la del primero. Salvo que el artículo anterior termine con una orden nueva.
      antes <- arts[[i - 1L]][["texto"]]
      if (!is.null(ordena) && !grepl(REGEX_ABRE_COMILLAS, arts[[i]][["texto"]], perl = TRUE))
        antes <- substr(antes, nchar(antes) - 200L, nchar(antes))
      nueva <- que_ordena(antes)
      if (!is.null(nueva)) ordena <- nueva
      etiqueta <- arts[[i]][["etiqueta"]]
      # «Incorpórase el siguiente artículo 12 transitorio», y adentro dice «Artículo 12».
      anterior <- arts[[i - 1L]][["texto"]]
      if (grepl("art[i\u00ed]culo \\S+ transitorio:?\\s*$", anterior, perl = TRUE))
        etiqueta <- paste(etiqueta, "transitorio")
      ajeno <- list(norma = destino$nombre, articulo = etiqueta, ordena = ordena,
                    lo_trae = propio[["etiqueta"]])
      if (!is.null(destino$slug)) {
        otra <- normas[[match(destino$slug, slugs)]]
        suyo <- Filter(function(a) identical(tolower(sin_grado(a[["etiqueta"]])), tolower(sin_grado(etiqueta))),
                       otra[["articulos"]])
        ajeno$slug <- destino$slug
        if (length(suyo) == 1L) {
          ajeno$id <- suyo[[1]][["id"]]
          # Lo que esta ley escribió rige todavía si nadie lo cambió después.
          despues <- Filter(function(m) m[["publicada"]] > n[["publicada"]], suyo[[1]][["modificaciones"]])
          ajeno$cambio_despues <- length(despues) > 0L
        }
      }
      arts[[i]][["ajeno"]] <- ajeno
      arts[[i]][["etiqueta"]] <- articulo_de(etiqueta, destino$nombre)
    }
    n[["articulos"]] <- arts
    n
  })
}
