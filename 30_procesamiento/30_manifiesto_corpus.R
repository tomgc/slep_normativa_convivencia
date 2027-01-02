# =============================================================================
# 30_manifiesto_corpus.R
# -----------------------------------------------------------------------------
# Proposito: clasificar cada documento del corpus en sin_cambio / nuevo /
#            modificado comparando su huella contra la corrida anterior, y
#            escribir 40_salidas/datos/manifiesto_corpus.json.
#            Es el primer paso del pipeline: lo que decide aqui gobierna que
#            vuelve a extraer el paso 31.
#
# Incorporar una norma nueva es, gracias a esto, dejar el PDF con nombre canonico
# en 20_insumos/normativa/ y correr 00_run_all.R. Nada mas manual.
#
# LA HUELLA NO ES SOLO EL PDF. Tiene cuatro componentes, y los cuatro pueden cambiar
# la salida del paso 31 sin que el PDF se mueva un byte:
#   1. el PDF,
#   2. la transcripcion OCR, si la hay (corregir una pagina tiene que reprocesar),
#   3. el `origen_texto` que declara la curaduria (declarar un documento como
#      transcripcion cambia como se extrae: por pagina y sin reflujo),
#   4. el codigo que lee: 31_extraer_texto.R y los parametros que usa. Sin el,
#      corregir la lectura no volvia a leer nada en una maquina con resultados
#      guardados, y el sitio local seguia mostrando el texto de la version anterior.
# Un manifiesto que solo mirara el PDF dejaria fuera del sitio tanto las
# correcciones humanas del OCR como las decisiones de la curaduria.
#
# LA FECHA DE MODIFICACION NO CUENTA, manda el hash: copiar el corpus, restaurar
# un respaldo o clonar el repositorio cambia mtime en todos los archivos sin
# cambiar un solo byte, y eso no es motivo para reprocesar nada.
#
# El manifiesto vive en 40_salidas/ porque es derivado y regenerable: borrarlo
# equivale a declarar todo el corpus como nuevo, que es justo lo que se quiere
# tras un `rm -rf 40_salidas/`.
# =============================================================================

source(here::here("10_utils", "10_utils.R"))
instalar_si_falta(c("jsonlite", "fs", "here", "tools"))
source(here::here("10_utils", "10_configuracion.R"))
source(here::here("10_utils", "10_secciones.R"))

ORIGEN <- "30_manifiesto"

# ---- Huella del codigo que lee -----------------------------------------------
# Un solo valor para todo el corpus. Se resume el texto de las lineas y no el archivo:
# asi da lo mismo en una maquina que guarda los finales de linea de otra forma.
# PARAMETROS_LECTURA nombra lo que 31 toma de 10_configuracion.R. No se resume el
# archivo de configuracion completo: agregar un alias del buscador obligaria a leer
# todo de nuevo.
PARAMETROS_LECTURA <- c("MIN_CHARS_ALFABETICOS", "SEPARADOR_PAGINA_OCR", "MAX_BLOQUES_FICHA",
                        "REGEX_FICHA_ORIGEN", "REGEX_PIE_ORIGEN", "REGEX_ENCABEZADO_ARTICULO")
leer_codigo <- function(...) readLines(here::here(...), warn = FALSE, encoding = "UTF-8")
huella_lineas <- function(lineas) {
  tmp <- tempfile()
  on.exit(unlink(tmp), add = TRUE)
  con <- file(tmp, open = "wb")
  writeBin(charToRaw(paste(enc2utf8(lineas), collapse = "\n")), con)
  close(con)
  unname(tools::md5sum(tmp))
}
HUELLA_CODIGO <- huella_lineas(c(
  leer_codigo("30_procesamiento", "31_extraer_texto.R"),
  vapply(PARAMETROS_LECTURA, function(p) paste(p, get(p), sep = "="), character(1))))

# Un documento que se lee por sus secciones depende ademas de lo que declara de ellas y del
# codigo que las aplica. Solo esos: cambiar ese codigo no obliga a leer de nuevo las leyes.
SECCIONES <- leer_secciones()

# ---- Huella de un documento --------------------------------------------------
# El PDF, su transcripcion si existe, lo que declara la curaduria y el codigo que lee.
# Se combinan en una sola cadena para que un cambio en cualquiera mueva la huella.
huella_documento <- function(slug) {
  pdf   <- ruta_normativa(paste0(slug, ".pdf"))
  h_pdf <- unname(tools::md5sum(pdf))

  # tools::md5sum() resume ARCHIVOS, no cadenas. Para resumir el conjunto de
  # paginas transcritas se escriben sus hashes a un temporal y se resume ese
  # archivo: es lo unico que la base de R ofrece sin sumar una dependencia solo
  # para esto.
  dir_ocr <- ruta_insumos("ocr", slug)
  h_ocr <- NA_character_
  if (fs::dir_exists(dir_ocr)) {
    paginas <- sort(fs::dir_ls(dir_ocr, glob = "*.txt"))
    if (length(paginas) > 0L) {
      tmp <- tempfile()
      on.exit(unlink(tmp), add = TRUE)
      writeLines(paste(basename(paginas), unname(tools::md5sum(paginas))), tmp)
      h_ocr <- unname(tools::md5sum(tmp))
    }
  }

  # Tercer componente: el `origen_texto` que declara la curaduria. No es un
  # metadato mas: DETERMINA la extraccion, porque un documento declarado
  # transcripcion se extrae por pagina y sin reflujo aunque su PDF traiga capa de
  # texto. Sin esto en la huella, cambiar esa declaracion no reprocesaba el
  # documento y el sitio seguia mostrando la version anterior indefinidamente.
  # Medido el 2026-08-25 al pasar el dictamen 078 a ocr_pendiente_revision.
  ruta_cur <- ruta_insumos("curaduria", "metadatos_curados.json")
  h_origen <- if (fs::file_exists(ruta_cur)) {
    cur <- jsonlite::fromJSON(ruta_cur, simplifyDataFrame = FALSE)[["normas"]][[slug]]
    if (is.null(cur[["origen_texto"]])) "-" else cur[["origen_texto"]]
  } else "-"

  h_secciones <- if (!is.null(SECCIONES[[slug]])) huella_lineas(c(
    leer_codigo("10_utils", "10_secciones.R"), jsonlite::toJSON(SECCIONES[[slug]], auto_unbox = TRUE)))

  c(list(slug = slug, md5_pdf = h_pdf, md5_ocr = h_ocr, origen_declarado = h_origen),
    if (!is.null(h_secciones)) list(secciones = h_secciones),
    list(huella = paste(c(h_pdf, if (is.na(h_ocr)) "-" else h_ocr, h_origen, HUELLA_CODIGO, h_secciones),
                        collapse = ":")))
}

# ---- Clasificacion -----------------------------------------------------------
# Funcion pura sobre (lista de slugs, manifiesto previo). Se aisla asi para poder
# calibrarla contra un corpus de prueba sin tocar el real.
clasificar_corpus <- function(slugs, previo) {
  huellas_previas <- setNames(
    vapply(previo, function(d) d$huella, character(1)),
    vapply(previo, function(d) d$slug, character(1))
  )
  lapply(slugs, function(s) {
    h <- huella_documento(s)
    estado <- if (!s %in% names(huellas_previas)) "nuevo"
              else if (!identical(unname(huellas_previas[[s]]), h$huella)) "modificado"
              else "sin_cambio"
    c(h, list(estado = estado))
  })
}

# ---- Corrida -----------------------------------------------------------------
RUTA_MANIFIESTO_CORPUS <- ruta_datos("manifiesto_corpus.json")

previo <- if (fs::file_exists(RUTA_MANIFIESTO_CORPUS)) {
  jsonlite::fromJSON(RUTA_MANIFIESTO_CORPUS, simplifyDataFrame = FALSE)$documentos
} else list()

slugs <- sort(sub("\\.pdf$", "", basename(fs::dir_ls(ruta_normativa(), glob = "*.pdf"))))
sin_pdf <- setdiff(names(SECCIONES), slugs)
if (length(sin_pdf) > 0L) stop("secciones_documentos.json nombra un documento sin PDF: ", paste(sin_pdf, collapse = ", "))
if (length(slugs) == 0L) stop("No hay PDF en ", ruta_normativa())

clasificacion <- clasificar_corpus(slugs, previo)
estados <- table(factor(vapply(clasificacion, function(d) d$estado, character(1)),
                        levels = c("sin_cambio", "nuevo", "modificado")))

log_msg(sprintf("Corpus: %d documentos — %d sin cambio, %d nuevos, %d modificados.",
                length(slugs), estados[["sin_cambio"]], estados[["nuevo"]],
                estados[["modificado"]]),
        origen = ORIGEN)

for (d in clasificacion) {
  if (d$estado != "sin_cambio") {
    log_msg(sprintf("  %-14s %s", toupper(d$estado), d$slug), origen = ORIGEN)
  }
}

fs::dir_create(ruta_datos())
escribir_atomico(
  # Sin marca de tiempo a proposito: la fecha la da el historial de Git, y un
  # timestamp aqui haria que el archivo cambiara en cada corrida aunque el corpus
  # fuera identico, ensuciando cada diff sin aportar nada.
  list(
    generado_por = "30_procesamiento/30_manifiesto_corpus.R",
    n_documentos = length(clasificacion),
    documentos = unname(clasificacion)
  ),
  RUTA_MANIFIESTO_CORPUS,
  function(o, p) jsonlite::write_json(o, p, auto_unbox = TRUE, pretty = TRUE)
)
