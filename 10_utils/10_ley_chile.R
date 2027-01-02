# =============================================================================
# 10_ley_chile.R - lo que Ley Chile dice de una ley, un decreto o un código
# -----------------------------------------------------------------------------
# Ley Chile es el sitio de la Biblioteca del Congreso Nacional de donde salen esos
# documentos. Aquí se leen dos cosas suyas:
#   1. la versión del documento cargado, que viene en su primera página;
#   2. qué norma modificó cada artículo, que viene en las notas al margen y está
#      guardado en 20_insumos/curaduria/modificaciones_ley_chile.json.
# Los PDF que se publican van SIN notas al margen, porque al leerlos las notas se
# mezclan con el articulado. Por eso ese dato vive en un archivo aparte, que ningún
# script escribe.
# Lo usan 32_segmentar_articulos.R y 33_relaciones.R; lo prueba
# tests/probar_modificaciones.R.
# Creado: 2027-01-01 (encargo 20270101_leyes_bien_leidas)
# =============================================================================

# Los tipos que se consultan en Ley Chile: de ellos se declara la vigencia con la fecha de
# su versión. Una resolución también puede estar ahí, pero la dicta un servicio y su
# vigencia se comprueba en el sitio de ese servicio.
TIPOS_LEY_CHILE <- c("ley", "dfl", "dto", "codigo")

RUTA_MODIFICACIONES <- ruta_insumos("curaduria", "modificaciones_ley_chile.json")

# ---- Fechas de la ficha -----------------------------------------------------
MESES_LEY_CHILE <- c("ENE", "FEB", "MAR", "ABR", "MAY", "JUN",
                     "JUL", "AGO", "SEP", "OCT", "NOV", "DIC")

# La fecha de una línea de la ficha de Ley Chile, como AAAA-MM-DD, o NULL si el
# documento no la trae. La Biblioteca ha escrito la ficha de dos formas:
#   «Versión: Última Versión De : 01-JUL-2026» y «Tipo Versión: Única De : 12-SEP-2009».
fecha_de_ficha <- function(cabecera, campo = c("version", "publicacion", "promulgacion")) {
  patron <- switch(match.arg(campo),
    version     = "^(?:Tipo )?Versi[oó]n ?:.*De ?: ?([0-9]{2})-([A-Z]{3})-([0-9]{4})",
    publicacion = "^(?:Fecha )?Publicaci[oó]n ?: ?([0-9]{2})-([A-Z]{3})-([0-9]{4})",
    promulgacion = "Promulgaci[oó]n ?: ?([0-9]{2})-([A-Z]{3})-([0-9]{4})")
  m <- regmatches(cabecera, regexec(patron, cabecera, perl = TRUE))
  m <- m[lengths(m) == 4L]
  if (length(m) == 0L) return(NULL)
  mes <- match(m[[1]][3], MESES_LEY_CHILE)
  if (is.na(mes)) return(NULL)
  sprintf("%s-%02d-%s", m[[1]][4], mes, m[[1]][2])
}

# Ninguna norma rige antes de publicarse. Si la ficha dice que sí, la fecha de la versión
# está mal en Ley Chile y el sitio no la repite: la explica en la ficha de la norma.
# Las fechas van como AAAA-MM-DD, y así escritas se ordenan solas.
version_creible <- function(n) {
  !is.null(n[["version"]]) && (is.null(n[["publicada"]]) || n[["version"]] >= n[["publicada"]])
}

# ---- Lectura del archivo de modificaciones ----------------------------------
es_fecha_iso <- function(x) is.character(x) && length(x) == 1L &&
  grepl("^[0-9]{4}-[0-9]{2}-[0-9]{2}$", x) && !is.na(as.Date(x, format = "%Y-%m-%d"))

# Lee y revisa. Devuelve el contenido tal cual; se detiene si una norma nombra a otra
# que no está en `modificatorias`, que es como se ve un nombre mal escrito.
leer_modificaciones <- function(ruta = RUTA_MODIFICACIONES) {
  x <- jsonlite::fromJSON(ruta, simplifyVector = FALSE)
  reparos <- character(0)
  if (!es_fecha_iso(x[["consultado"]])) reparos <- c(reparos, "`consultado` no es una fecha")
  for (m in names(x[["modificatorias"]])) {
    k <- x[["modificatorias"]][[m]]
    if (!es_fecha_iso(k[["publicada"]])) reparos <- c(reparos, sprintf("«%s» sin fecha de publicación", m))
    # Un decreto puede publicarse meses después de dictarse. Se cita por el año en que se
    # dictó, y ese año no se puede deducir de la fecha que traen las notas.
    campo <- if (startsWith(m, "Decreto")) "promulgada" else "publicada"
    if (!identical(sub("^.*, de ", "", m), substr(paste0(k[[campo]], ""), 1L, 4L))) {
      reparos <- c(reparos, sprintf("«%s»: el año no es el de `%s`", m, campo))
    }
  }
  for (s in names(x[["normas"]])) {
    n <- x[["normas"]][[s]]
    if (!es_fecha_iso(n[["version"]])) reparos <- c(reparos, sprintf("%s: `version` no es una fecha", s))
    ajenas <- setdiff(unlist(lapply(n[["articulos"]], names)), names(x[["modificatorias"]]))
    if (length(ajenas) > 0L) {
      reparos <- c(reparos, sprintf("%s: nombra «%s», que no está en `modificatorias`", s,
                                    paste(ajenas, collapse = "», «")))
    }
  }
  if (length(reparos) > 0L) {
    stop(basename(ruta), ":\n  ", paste(reparos, collapse = "\n  "), call. = FALSE)
  }
  x
}

# ---- Lo que se agrega a cada norma -------------------------------------------
# Pone en la norma su identificador en Ley Chile y, en cada artículo, qué normas lo
# modificaron, de la más antigua a la más nueva. Se detiene si la versión guardada no es
# la del PDF (se cambió el documento y no sus modificaciones, o al revés) o si nombra un
# artículo que la norma no tiene.
con_modificaciones <- function(n, datos) {
  d <- datos[["normas"]][[n[["slug"]]]]
  if (is.null(d)) return(n)
  if (!identical(d[["version"]], n[["version"]])) {
    stop(sprintf(paste0("%s: el PDF es la versión del %s y sus modificaciones son de la versión del %s.\n",
                        "  Hay que actualizar las dos cosas a la vez: el PDF y %s."),
                 n[["slug"]], if (is.null(n[["version"]])) "(sin fecha)" else n[["version"]],
                 d[["version"]], basename(RUTA_MODIFICACIONES)), call. = FALSE)
  }
  ids <- vapply(n[["articulos"]], function(a) a[["id"]], character(1))
  sobran <- setdiff(names(d[["articulos"]]), ids)
  if (length(sobran) > 0L) {
    stop(sprintf("%s: %s nombra artículos que la norma no tiene: %s.", n[["slug"]],
                 basename(RUTA_MODIFICACIONES), paste(sobran, collapse = ", ")), call. = FALSE)
  }
  n[["id_ley_chile"]] <- d[["id_ley_chile"]]
  n[["articulos"]] <- lapply(n[["articulos"]], function(a) {
    m <- d[["articulos"]][[a[["id"]]]]
    if (length(m) == 0L) return(a)
    a[["modificaciones"]] <- lapply(names(m), function(k) {
      d <- datos[["modificatorias"]][[k]]
      c(list(norma = k), d[intersect(names(d), c("publicada", "id_ley_chile"))], list(donde = m[[k]]))
    })
    fechas <- vapply(a[["modificaciones"]], function(x) x[["publicada"]], character(1))
    a[["modificaciones"]] <- a[["modificaciones"]][order(fechas, method = "radix")]
    a
  })
  n
}

# La más nueva. Si dos normas se publicaron el mismo día, las dos.
ultima_modificacion <- function(articulo) {
  m <- articulo[["modificaciones"]]
  if (length(m) == 0L) return(list())
  fechas <- vapply(m, function(x) x[["publicada"]], character(1))
  m[fechas == max(fechas)]
}

enlace_ley_chile <- function(id) paste0("https://www.bcn.cl/leychile/navegar?idNorma=", id)
