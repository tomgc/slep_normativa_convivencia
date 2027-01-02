# =============================================================================
# 10_citas.R - como se reconoce que un texto cita a una norma
# -----------------------------------------------------------------------------
# Una norma chilena no se identifica solo por su numero: hay un «DFL N° 1» por cada
# ministerio y por cada año. Aqui vive la regla completa: las formas en que se cita a
# cada norma y el año que acompaña a la cita. No escribe nada.
# Lo usan 33_relaciones.R (que norma cita a cual) y 10_atribucion.R (a que norma
# pertenece un articulo transcrito dentro de otra). Hasta el 2027-01-01 estaba en 33.
# =============================================================================

# ---- Patron de cita de una norma --------------------------------------------
# El numero SOLO no sirve: "24" aparece en cualquier texto legal como cifra. El
# patron exige la palabra del tipo delante, admite la abreviatura y el simbolo de
# numero, y tolera el punto de millar ("20.370" o "20370").
#
# Los DOS lookaheads finales impiden que una norma de numero bajo se de por citada
# dentro de un numero mayor. Hacen falta los dos y son distintos:
#   (?!\\d)   corta "18.962" (tras casar el "1" viene "8")
#   (?!\\.\\d)  corta "1.111" (tras casar el "1" viene ".1")
# Con un solo lookahead combinado (?![\\d.]\\d) el primero se escapaba, y el patron
# de la ley 1 daba por citada esa norma dentro de "ley N° 18.962".
PALABRAS_TIPO <- c(
  ley      = "ley(?:es)?",
  dfl      = "d\\.?\\s?f\\.?\\s?l\\.?|decreto con fuerza de ley",
  dto      = "decreto(?:s)?(?:\\s+supremo)?|dto\\.?",
  circular = "circular(?:es)?",
  rex      = "resoluci[oó]n(?:\\s+exenta)?|rex\\.?",
  dictamen = "dict[aá]men(?:es)?"
)
# Una circular de la Superintendencia lleva el numero de la resolucion exenta que la
# aprueba, y se cita de las dos maneras, este cargada como circular o como resolucion.
APRUEBA_CIRCULAR <- "(?i)^(?:aprueba\\s+)?(?:la\\s+)?circular\\b"
palabras_de <- function(tipo, circular = FALSE)
  paste(PALABRAS_TIPO[if (identical(tipo, "circular") || circular) c("circular", "rex") else tipo], collapse = "|")

patron_cita <- function(tipo, numero, circular = FALSE) {
  n <- suppressWarnings(as.integer(numero))
  if (is.na(n)) return(NULL)
  # 20370 -> "20\.?370"; 24 -> "24". Se admite el punto de millar opcional.
  digitos <- as.character(n)
  con_punto <- if (nchar(digitos) > 3L) {
    paste0(substr(digitos, 1, nchar(digitos) - 3L), "\\.?",
           substr(digitos, nchar(digitos) - 2L, nchar(digitos)))
  } else digitos
  paste0("(?i)\\b(?:", palabras_de(tipo, circular), ")\\s*",
         "(?:n\\s*[°ºo]?\\s*|n[°º]\\s*|num\\.?\\s*)?",
         "0*", con_punto, "(?!\\d)(?!\\.\\d)")
}

# Una norma que se nombra por su nombre («Código Penal», «Ley General de Educación») se
# cita tambien asi. Las vocales aceptan la forma con y sin tilde.
patron_nombre <- function(nombre) {
  if (is.null(nombre)) return(NULL)
  x <- tolower(stringi::stri_trans_general(nombre, "Latin-ASCII"))
  paste0("(?i)\\b", gsub(" ", "\\\\s+", .tolerar_tildes(x)), "\\b")
}

# De cada norma, las formas en que se la cita: su numero, su nombre y, si es el texto
# refundido de una ley, el numero de esa ley. Quien cita la Ley 20.370 habla de la Ley
# General de Educación vigente, y ahi tiene que llegar.
# `homonima` dice que otra norma del sitio tiene el mismo tipo y numero (hay dos «Decreto
# con Fuerza de Ley 2»): entonces el numero sin su anio no dice cual es.
# Anios validos: el de la norma mas los que declare la curaduria. Un texto refundido tiene
# mas de una fecha legitima: el dictamen 52/77 refunde uno de 2020 y otro de 2025, y una
# cita al "Dictamen N° 52, de 2020" apunta a ese mismo documento aunque el catalogo lo
# ubique en 2025.
# Una lamina o un extracto cuya version completa esta en el sitio no recibe citas: quien cita
# la Circular 586 habla de la circular.
formas_de_cita <- function(normas) {
  normas <- Filter(function(n) is.null(n[["completo_en"]]), normas)
  names(normas) <- vapply(normas, function(n) n[["slug"]], character(1))
  refundida_en <- unlist(lapply(normas, function(n)
    if (isTRUE(n[["vigencia"]][["texto_refundido"]])) n[["vigencia"]][["sustituido_por"]]))
  formas <- lapply(normas, function(n) {
    if (n[["slug"]] %in% names(refundida_en)) return(list(patrones = NULL))
    refunde <- normas[names(refundida_en)[refundida_en == n[["slug"]]]]
    numero <- if (is.null(n[["numero"]])) NULL else patron_cita(n[["tipo"]], n[["numero"]],
      circular = identical(n[["tipo"]], "rex") && grepl(APRUEBA_CIRCULAR, paste0(n[["titulo"]], ""), perl = TRUE))
    otras <- Filter(function(o) !identical(o[["slug"]], n[["slug"]]) &&
                      identical(o[["tipo"]], n[["tipo"]]) && identical(o[["numero"]], n[["numero"]]), normas)
    list(numero = numero, homonima = !is.null(numero) && length(otras) > 0L,
         patrones = unlist(c(numero, patron_nombre(n[["nombre"]]),
                             lapply(refunde, function(r) patron_cita(r[["tipo"]], r[["numero"]])))),
         anios = unlist(c(n[["anio"]], n[["anios_alternativos"]],
                          lapply(refunde, function(r) r[["anio"]]))))
  })
  Filter(function(f) length(f$patrones) > 0L, formas)
}

# ---- Anio que acompana a una cita -------------------------------------------
# El numero chileno NO identifica una norma por si solo (hay un "DFL N° 1" por
# ministerio y por anio), asi que cuando la cita trae anio y NO coincide con el
# de la norma de destino, la cita es de OTRA norma homonima y la relacion se
# descarta. Las citas sin anio se conservan: no hay evidencia de que apunten a
# otra cosa, y la cita literal queda a la vista para que el lector juzgue.
#
# El anio viene en DOS formas y hay que leer las dos:
#
#   de_aaaa  Prosa: "..., de 2005, del Ministerio de Educacion".
#   d_o      Nota marginal de modificacion de la BCN, en los textos refundidos:
#            "Decreto 215, EDUCACION Art. UNICO N° 1 D.O. 05.01.2012". No es
#            prosa: es el aparato de modificaciones del documento, y la fecha
#            del Diario Oficial es la de la norma nombrada al inicio de la nota.
#
# Las dos formas necesitan ventana y corte DISTINTOS, y por eso no se unifican:
#
# (a) Ventana. Al aplanar las dos columnas del PDF, la nota marginal se
#     INTERCALA linea a linea con el cuerpo, de modo que su fecha queda lejos de
#     su cabecera. Medido el 2026-08-26 sobre los 42 candidatos de dto_453:
#     distancia mediana 132 caracteres, maxima 230. Con la ventana de prosa (60)
#     solo 15 de los 42 traian fecha; con 300 la traen los 42, y subir a 360 no
#     agrega ninguno.
# (b) Corte. El corte de prosa se detiene en CUALQUIER palabra de tipo, porque
#     en "Ley N° 21.430; D.F.L. N° 2, de 2009" el "de 2009" es del segundo. Ese
#     corte es inservible a 300 caracteres: el cuerpo intercalado nombra leyes y
#     decretos todo el tiempo y cortaria mucho antes de la fecha. Para la forma
#     D.O. se corta en la CABEZA DE OTRA NOTA (palabra de tipo + numero + coma
#     inmediata), que es lo unico que puede reclamar esa fecha para si.
#     Control medido sobre el corpus completo: con este corte, la unica remision
#     que cambia de veredicto es dto_453 -> dto_215. SIN el, se descartaba
#     ademas dictamen_71 -> ley_20370, cuya cola dice "...del decreto con fuerza
#     de ley Nº 1, de 2005. D.O. 02.07.2010" y esa fecha es del DFL, no de la ley.
VENTANA_ANIO_CITA <- 60L
VENTANA_ANIO_DO   <- 300L

REGEX_CORTE_PROSA <- paste0(";|(?i)\\b(?:", paste(PALABRAS_TIPO, collapse = "|"), ")\\b")
REGEX_CABEZA_NOTA <- paste0("(?i)\\b(?:", paste(PALABRAS_TIPO, collapse = "|"),
                            ")\\s*(?:n\\s*[°ºo]?\\s*|n[°º]\\s*|num\\.?\\s*)?",
                            "[0-9][0-9.\\-]*\\s*,")
# Sin distinguir mayusculas: un encabezado dice «DECRETO CON FUERZA DE LEY Nº 1, DE 2005», y
# sin leer ese año la cita se le atribuia al Estatuto Docente, que es el DFL 1 de 1996.
# Y la Ley 21.827 escribe «decreto con fuerza de ley N° 2, 1998», sin el «de».
REGEX_ANIO_PROSA  <- "(?i)(?:\\bde\\s+|^,\\s*)((?:19|20)[0-9]{2})\\b"
REGEX_ANIO_DO     <- "(?i)D\\.?\\s?O\\.?\\s*[0-9]{1,2}[.\\-/][0-9]{1,2}[.\\-/]((?:19|20)[0-9]{2})"

# Se extrae el anio del texto que caso, NO la primera corrida de digitos: en
# "D.O. 05.01.2012" la primera corrida es el dia.
.anio_de <- function(m) if (length(m) == 0L) NA_integer_ else
  as.integer(regmatches(m[1], regexpr("(?:19|20)[0-9]{2}", m[1])))

# Devuelve el anio Y la forma en que se leyo. La forma viaja al registro de
# descartadas: un filtro que no dice por que vio un anio no se puede auditar.
anio_de_la_cita <- function(texto, desde) {
  cortar <- function(x, re) {
    p <- regexpr(re, x, perl = TRUE)
    if (p > 0L) substr(x, 1, p - 1L) else x
  }
  prosa <- cortar(substr(texto, desde, desde + VENTANA_ANIO_CITA), REGEX_CORTE_PROSA)
  a <- .anio_de(regmatches(prosa, regexpr(REGEX_ANIO_PROSA, prosa, perl = TRUE)))
  if (!is.na(a)) return(list(anio = a, forma = "de_aaaa"))
  nota <- cortar(substr(texto, desde, desde + VENTANA_ANIO_DO), REGEX_CABEZA_NOTA)
  a <- .anio_de(regmatches(nota, regexpr(REGEX_ANIO_DO, nota, perl = TRUE)))
  if (!is.na(a)) return(list(anio = a, forma = "d_o"))
  list(anio = NA_integer_, forma = NA_character_)
}

# La primera cita de un texto que es de esta norma, con lo que dice y donde empieza. Se
# miran todas, en orden: un mismo articulo puede nombrar el DFL 2 de 1998 y, mas abajo, el
# de 2009. Si ninguna es suya porque el año no calza, devuelve la primera con `aceptada`
# en falso, para que quede registrada. NULL si no hay ninguna.
cita_de <- function(texto, formas) {
  citas <- do.call(rbind, lapply(formas$patrones, function(p) {
    pos <- gregexpr(p, texto, perl = TRUE)[[1]]
    if (pos[1] == -1L) NULL else data.frame(desde = as.integer(pos), largo = attr(pos, "match.length"))
  }))
  if (is.null(citas)) return(NULL)
  citas <- citas[order(citas$desde), ]
  rechazada <- NULL
  for (k in seq_len(nrow(citas))) {
    fin <- citas$desde[k] + citas$largo[k]
    literal <- trimws(substr(texto, citas$desde[k], fin - 1L))
    lectura <- anio_de_la_cita(texto, fin)
    sin_anio <- is.na(lectura$anio)
    # El numero de dos homonimas, sin año: no se sabe de cual habla.
    if (sin_anio && formas$homonima && grepl(formas$numero, literal, perl = TRUE)) next
    r <- list(literal = literal, desde = citas$desde[k], anio = lectura$anio, forma = lectura$forma,
              aceptada = sin_anio || length(formas$anios) == 0L || lectura$anio %in% formas$anios)
    if (r$aceptada) return(r)
    if (is.null(rechazada)) rechazada <- r
  }
  rechazada
}
