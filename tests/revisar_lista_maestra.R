# =============================================================================
# revisar_lista_maestra.R
# -----------------------------------------------------------------------------
# Proposito: comprobar que la lista maestra de documentos esta completa, no se
#            contradice y dice lo mismo que el sitio y que los archivos, y dejar
#            una vista en Excel para el equipo.
#
# La lista es 50_documentacion/activa/50_lista_maestra_documentos.csv y la editan
# las personas y las sesiones de trabajo. ESTE SCRIPT NO LA ESCRIBE: si lo
# hiciera, una corrida podria borrar una aprobacion del equipo de convivencia.
# Sus reglas y el significado de cada columna: 50_biblioteca_documentos.md, en la
# misma carpeta.
#
# Un ERROR detiene la corrida: la lista se contradice. Un AVISO no: es trabajo
# pendiente (una revision atrasada, un archivo que no esta en esta maquina).
#
# Uso, desde la raiz del proyecto:
#   Rscript tests/revisar_lista_maestra.R
#   Rscript tests/revisar_lista_maestra.R --sin-vista
#
# Con --sin-vista comprueba lo mismo y no escribe el Excel. Asi la corre cada
# publicacion del sitio (.github/workflows/publicar.yml).
# =============================================================================

source(here::here("10_utils", "10_utils.R"))
CON_VISTA <- !"--sin-vista" %in% commandArgs(trailingOnly = TRUE)
instalar_si_falta(c("dplyr", "tibble", "jsonlite", "fs", "here", if (CON_VISTA) "openxlsx"))
source(here::here("10_utils", "10_configuracion.R"))
source(here::here("10_utils", "10_ley_chile.R"))
suppressPackageStartupMessages(library(dplyr))

ORIGEN <- "lista_maestra"
RUTA_LISTA  <- here::here("50_documentacion", "activa", "50_lista_maestra_documentos.csv")
RUTA_VISTA  <- ruta_salidas("intermedios", "lista_maestra.xlsx")
CARPETAS    <- c(ruta_salidas("intermedios", "textos_por_cargar"), ruta_normativa(),
                 ruta_insumos("normativa_servicio_local"))
DIAS_REVISION <- 35L   # la revision es mensual; pasado este plazo, se avisa

# ---- Columnas y valores permitidos ------------------------------------------
COLUMNAS <- c(
  id = "Identificador", documento = "Documento", tipo = "Tipo", numero = "Número",
  anio = "Año", organismo = "Organismo", materia = "Materia", fuerza = "Fuerza",
  alcance = "Alcance", tanda = "Tanda de carga", rutas = "Rutas que lo usan",
  vigencia = "Vigencia", fuente_vigencia = "Fuente de la vigencia",
  version_oficial = "Versión oficial", version_en_sitio = "Versión en el sitio",
  reemplazado_por = "Reemplazado por", enlace_oficial = "Enlace oficial",
  estado_descarga = "Estado de descarga", fecha_descarga = "Fecha de descarga",
  via_descarga = "Vía de descarga", intentos_descarga = "Intentos de descarga",
  archivo = "Archivo", paginas = "Páginas", huella_md5 = "Huella del archivo",
  forma_texto = "Forma del texto", estado_transcripcion = "Estado de la transcripción",
  aprobacion_convivencia = "Aprobación de convivencia",
  aprobacion_por = "Aprobada por", aprobacion_fecha = "Fecha de aprobación",
  estado_biblioteca = "Estado en la biblioteca",
  fecha_incorporacion = "Fecha de incorporación", nombre_en_sitio = "Nombre en el sitio",
  fecha_alta = "Fecha de ingreso a la lista", ultima_revision = "Última revisión",
  siguiente_paso = "Siguiente paso", responsable = "Responsable",
  observaciones = "Observaciones"
)
VALORES <- list(
  fuerza = c("Obliga", "Interpreta", "Orienta", "Caso resuelto"),
  alcance = c("Núcleo", "Integral", "Exhaustiva"),
  tanda = c("Base", "1", "2", "3", "4", "5", "Por asignar", "Ninguna"),
  vigencia = c("Vigente", "Rige más adelante", "Sin confirmar", "Sin efecto",
               "Sustituido", "No es una norma", "Todavía no se dicta"),
  estado_descarga = c("Descargado", "Falta descargar", "No está publicado",
                      "Todavía no se dicta", "Por definir"),
  via_descarga = c("Sesión", "Navegador", "Consola", "Titular", "Sin registro"),
  forma_texto = c("Texto digital", "Escaneo", "Escaneo con reconocimiento automático"),
  estado_transcripcion = c("No requiere", "Por transcribir", "Sin revisar", "Revisada"),
  aprobacion_convivencia = c("No requiere", "Pendiente", "Con observaciones", "Aprobada"),
  estado_biblioteca = c("En el sitio, al día", "En el sitio, con una versión anterior",
                        "En el sitio, incompleto", "En el sitio, solo su ficha", "En el sitio, como histórico",
                        "Incorporado en otra ficha",
                        "Por incorporar", "Falta el documento", "No se incorpora")
)
FECHAS <- c("version_oficial", "version_en_sitio", "fecha_descarga", "aprobacion_fecha",
            "fecha_incorporacion", "fecha_alta", "ultima_revision")
SIEMPRE <- c("id", "documento", "tipo", "organismo", "materia", "fuerza", "alcance",
             "tanda", "vigencia", "estado_descarga", "estado_biblioteca",
             "aprobacion_convivencia", "fecha_alta", "ultima_revision",
             "siguiente_paso", "responsable")

errores <- character()
avisos  <- character()
# Agrega un mensaje por cada documento que no cumple la regla.
exigir <- function(ids, mensaje) {
  if (length(ids) > 0L) {
    errores <<- c(errores, sprintf("%s: %s", mensaje, paste(ids, collapse = ", ")))
  }
}
# Un aviso puede alcanzar a casi toda la lista (en la publicacion no estan los
# archivos descargados): se nombran los primeros y se cuentan todos.
avisar <- function(ids, mensaje) {
  if (length(ids) > 0L) {
    resto <- if (length(ids) > 15L) sprintf(" y %d más", length(ids) - 15L) else ""
    avisos <<- c(avisos, sprintf("%s (%d): %s%s", mensaje, length(ids),
                                 paste(head(ids, 15L), collapse = ", "), resto))
  }
}
vacio <- function(x) is.na(x) | !nzchar(x)

# ---- Lectura ----------------------------------------------------------------
# Todo como texto: un numero de norma o una fecha que R reinterprete ya no es lo
# que escribio la persona.
lineas <- readLines(RUTA_LISTA, encoding = "UTF-8", warn = FALSE)
lineas[[1L]] <- sub("^\ufeff", "", lineas[[1L]])
campos <- count.fields(textConnection(lineas), sep = ";", quote = "\"", comment.char = "")
if (any(!campos %in% length(COLUMNAS))) {
  stop(sprintf("La lista maestra tiene líneas que no traen %d columnas: %s", length(COLUMNAS),
               paste(which(!campos %in% length(COLUMNAS)), collapse = ", ")), call. = FALSE)
}
lista <- read.table(text = lineas, header = TRUE, sep = ";", quote = "\"",
                    comment.char = "", colClasses = "character", na.strings = "",
                    strip.white = TRUE, check.names = FALSE, encoding = "UTF-8") |>
  tibble::as_tibble()
if (!identical(names(lista), names(COLUMNAS))) {
  stop("Las columnas de la lista maestra no son las esperadas, o están en otro orden.",
       call. = FALSE)
}

# ---- 1. Cada fila por si sola -----------------------------------------------
exigir(lista$id[duplicated(lista$id)], "Identificador repetido")
exigir(lista$id[!grepl("^D[0-9]{3}$", lista$id)], "Identificador con otra forma que D001")
for (columna in SIEMPRE) {
  exigir(lista$id[vacio(lista[[columna]])],
         sprintf("Falta «%s»", COLUMNAS[[columna]]))
}
for (columna in names(VALORES)) {
  valor <- lista[[columna]]
  exigir(lista$id[!vacio(valor) & !valor %in% VALORES[[columna]]],
         sprintf("Valor no permitido en «%s»", COLUMNAS[[columna]]))
}
for (columna in FECHAS) {
  valor <- lista[[columna]]
  buena <- grepl("^[0-9]{4}-[0-9]{2}-[0-9]{2}$", valor) &
    !is.na(as.Date(valor, format = "%Y-%m-%d"))
  exigir(lista$id[!vacio(valor) & !buena],
         sprintf("Fecha que no está como año-mes-día en «%s»", COLUMNAS[[columna]]))
}

# ---- 2. Lo que un estado obliga a tener -------------------------------------
bajado <- lista$estado_descarga %in% "Descargado"
for (columna in c("archivo", "paginas", "huella_md5", "forma_texto", "via_descarga")) {
  exigir(lista$id[bajado & vacio(lista[[columna]])],
         sprintf("Descargado, pero sin «%s»", COLUMNAS[[columna]]))
}
exigir(lista$id[!bajado & !vacio(lista$archivo)], "Tiene archivo, pero no figura como descargado")
exigir(lista$id[!bajado & lista$estado_biblioteca != "Falta el documento"],
       "Sin descargar, pero su estado en la biblioteca dice otra cosa")
exigir(lista$id[!bajado & vacio(lista$intentos_descarga) &
                  lista$estado_descarga %in% c("Falta descargar", "No está publicado")],
       "Sin descargar y sin los intentos anotados")
exigir(lista$id[!vacio(lista$archivo) & duplicated(lista$archivo)], "Archivo repetido")
exigir(lista$id[lista$vigencia %in% c("Vigente", "Rige más adelante", "Sin efecto", "Sustituido") &
                  vacio(lista$fuente_vigencia)],
       "Declara una vigencia sin decir de dónde sale")

en_sitio <- startsWith(lista$estado_biblioteca, "En el sitio")
exigir(lista$id[en_sitio & (vacio(lista$nombre_en_sitio) | vacio(lista$fecha_incorporacion))],
       "Está en el sitio, pero sin nombre o sin fecha de incorporación")
exigir(lista$id[!en_sitio & !vacio(lista$fecha_incorporacion)],
       "Tiene fecha de incorporación, pero no está en el sitio")
con_versiones <- !vacio(lista$version_oficial) & !vacio(lista$version_en_sitio)
misma_version <- con_versiones & lista$version_oficial == lista$version_en_sitio
exigir(lista$id[lista$estado_biblioteca == "En el sitio, al día" & con_versiones & !misma_version],
       "Dice que está al día, pero la versión del sitio no es la oficial")
exigir(lista$id[lista$estado_biblioteca == "En el sitio, con una versión anterior" & misma_version],
       "Dice que el sitio tiene una versión anterior, pero es la oficial")
exigir(lista$id[!vacio(lista$reemplazado_por) & !lista$reemplazado_por %in% lista$id],
       "Reemplazado por un documento que no está en la lista")

# ---- 3. La aprobacion del equipo de convivencia -----------------------------
# Un texto digital oficial no se transcribe, asi que no hay nada que aprobar. Un
# escaneo si, salvo que no vaya a citarse.
escaneo <- startsWith(coalesce(lista$forma_texto, ""), "Escaneo")
se_cita <- !lista$estado_biblioteca %in% c("No se incorpora", "En el sitio, como histórico")
exigir(lista$id[escaneo & se_cita & lista$aprobacion_convivencia == "No requiere"],
       "Es un escaneo que se va a citar y figura sin aprobación por pedir")
exigir(lista$id[lista$aprobacion_convivencia == "Aprobada" &
                  (vacio(lista$aprobacion_por) | vacio(lista$aprobacion_fecha) |
                     !lista$estado_transcripcion %in% "Revisada")],
       "Aprobada sin quién, sin fecha o sin la transcripción revisada")
exigir(lista$id[lista$aprobacion_convivencia != "Aprobada" &
                  (!vacio(lista$aprobacion_por) | !vacio(lista$aprobacion_fecha))],
       "Tiene quién o cuándo aprobó, pero no figura como aprobada")
# Si el archivo cambio despues de aprobado, lo que se aprobo fue otro texto.
exigir(lista$id[lista$aprobacion_convivencia == "Aprobada" &
                  coalesce(lista$fecha_descarga > lista$aprobacion_fecha, FALSE)],
       "El archivo se volvió a descargar después de aprobado: la aprobación vuelve a «Pendiente»")

# ---- 4. La lista contra el sitio --------------------------------------------
catalogo <- jsonlite::read_json(ruta_datos("catalogo.json"))[["normas"]]
sitio <- tibble::tibble(
  nombre_en_sitio = vapply(catalogo, \(n) n[["slug"]], character(1)),
  tipo_sitio      = vapply(catalogo, \(n) n[["tipo"]], character(1)),
  origen_texto    = vapply(catalogo, \(n) n[["origen_texto"]], character(1)),
  version         = vapply(catalogo, \(n) coalesce(n[["version"]], NA_character_), character(1)),
  vigencia_sitio  = vapply(catalogo, \(n) n[["vigencia"]][["estado"]], character(1))
)
exigir(setdiff(sitio$nombre_en_sitio, lista$nombre_en_sitio),
       "Está publicado en el sitio y no está en la lista")
exigir(setdiff(lista$nombre_en_sitio[en_sitio], sitio$nombre_en_sitio),
       "La lista dice que está en el sitio y no está publicado")
cruce <- lista |>
  filter(en_sitio) |>
  inner_join(sitio, by = "nombre_en_sitio")
exigir(cruce$id[(cruce$origen_texto == "ocr_revisado") !=
                  (cruce$aprobacion_convivencia == "Aprobada")],
       "La aprobación de la lista y la que muestra el sitio no coinciden")
# De una ley, un decreto o un código, la versión la trae el propio PDF: la lista no puede
# decir otra. Y el sitio dice «Vigente» solo si la lista también lo dice.
con_version <- cruce |> filter(tipo_sitio %in% TIPOS_LEY_CHILE)
exigir(con_version$id[coalesce(con_version$version_en_sitio != con_version$version, TRUE)],
       "La versión de la lista no es la que trae el documento del sitio")
exigir(con_version$id[(con_version$vigencia_sitio == "vigente") != (con_version$vigencia == "Vigente")],
       "La vigencia de la lista y la que muestra el sitio no coinciden")

# ---- 5. La lista contra los archivos ----------------------------------------
# La huella (md5) dice si el archivo es el mismo que se registro. La carpeta de
# descargas vive en una sola maquina: que falte ahi es un aviso, no un error.
ruta_de <- function(archivo) {
  rutas <- fs::path(CARPETAS, archivo)
  rutas <- rutas[fs::file_exists(rutas)]
  if (length(rutas) == 0L) NA_character_ else as.character(rutas[[1L]])
}
con_archivo <- lista |>
  filter(!vacio(archivo)) |>
  mutate(ruta = vapply(archivo, ruta_de, character(1)))
avisar(con_archivo$id[is.na(con_archivo$ruta)], "El archivo no está en esta máquina")
presentes <- con_archivo |> filter(!is.na(ruta))
exigir(presentes$id[unname(tools::md5sum(presentes$ruta)) != presentes$huella_md5],
       "El archivo cambió: su huella no es la registrada")
if (fs::dir_exists(CARPETAS[[1L]])) {
  exigir(setdiff(basename(fs::dir_ls(CARPETAS[[1L]], glob = "*.pdf")), lista$archivo),
         "Archivo descargado que no está en la lista")
}

# ---- 6. Lo atrasado ---------------------------------------------------------
if (length(errores) == 0L) {
  dias <- as.integer(Sys.Date() - as.Date(lista$ultima_revision))
  avisar(lista$id[dias > DIAS_REVISION & lista$estado_biblioteca != "No se incorpora"],
         sprintf("Sin revisar desde hace más de %d días", DIAS_REVISION))
}

# ---- Resultado --------------------------------------------------------------
for (mensaje in avisos)  log_msg(mensaje, "AVISO", ORIGEN)
for (mensaje in errores) log_msg(mensaje, "ERROR", ORIGEN)
if (length(errores) > 0L) {
  stop(sprintf("La lista maestra tiene %d contradicciones; no se genera la vista.",
               length(errores)), call. = FALSE)
}

if (!CON_VISTA) {
  log_msg(sprintf("%d documentos, sin contradicciones y con %d avisos.",
                  nrow(lista), length(avisos)), "INFO", ORIGEN)
  quit(save = "no", status = 0L)
}

# ---- Vista en Excel ---------------------------------------------------------
contar <- function(columna) {
  lista |>
    count(valor = .data[[columna]], name = "documentos") |>
    arrange(desc(documentos)) |>
    mutate(aspecto = COLUMNAS[[columna]], .before = 1L)
}
resumen <- bind_rows(
  tibble::tibble(aspecto = "Total", valor = "Documentos en la lista", documentos = nrow(lista)),
  contar("estado_descarga"), contar("estado_biblioteca"),
  contar("aprobacion_convivencia"), contar("vigencia"), contar("tanda")
) |>
  rename(Aspecto = aspecto, Valor = valor, Documentos = documentos)
elegir <- function(datos, columnas) {
  datos |> select(all_of(columnas)) |> rename_with(\(x) unname(COLUMNAS[x]))
}
hojas <- list(
  "Resumen" = resumen,
  "Por conseguir" = lista |>
    filter(!bajado) |>
    elegir(c("id", "documento", "organismo", "estado_descarga", "intentos_descarga",
             "siguiente_paso", "responsable", "enlace_oficial")),
  "Por aprobar" = lista |>
    filter(aprobacion_convivencia %in% c("Pendiente", "Con observaciones")) |>
    arrange(vacio(rutas), tanda, id) |>
    elegir(c("id", "documento", "rutas", "tanda", "paginas", "forma_texto", "estado_transcripcion",
             "aprobacion_convivencia", "siguiente_paso", "enlace_oficial")),
  "Lista maestra" = elegir(lista, names(COLUMNAS))
)
libro <- openxlsx::createWorkbook()
encabezado <- openxlsx::createStyle(fgFill = "#F2F2F2", fontColour = "#333333",
                                    border = "bottom", borderColour = "#BFBFBF",
                                    valign = "center", wrapText = TRUE)
cuerpo <- openxlsx::createStyle(valign = "top", wrapText = TRUE)
ANCHOS <- c("Documento" = 46, "Siguiente paso" = 42, "Intentos de descarga" = 42,
            "Observaciones" = 46, "Enlace oficial" = 40, "Valor" = 42,
            "Fuente de la vigencia" = 40, "Archivo" = 40, "Huella del archivo" = 36,
            "Organismo" = 30, "Aspecto" = 30, "Nombre en el sitio" = 40,
            "Estado en la biblioteca" = 28, "Rutas que lo usan" = 26)
for (hoja in names(hojas)) {
  datos <- hojas[[hoja]]
  openxlsx::addWorksheet(libro, hoja, gridLines = FALSE)
  openxlsx::writeData(libro, hoja, datos, withFilter = nrow(datos) > 0L)
  openxlsx::addStyle(libro, hoja, encabezado, rows = 1L, cols = seq_along(datos))
  openxlsx::addStyle(libro, hoja, cuerpo, rows = seq_len(nrow(datos)) + 1L,
                     cols = seq_along(datos), gridExpand = TRUE)
  openxlsx::setColWidths(libro, hoja, cols = seq_along(datos),
                         widths = unname(coalesce(ANCHOS[names(datos)], 18)))
  openxlsx::setRowHeights(libro, hoja, rows = 1L, heights = 32)
  openxlsx::pageSetup(libro, hoja, orientation = "landscape", fitToWidth = TRUE,
                      fitToHeight = FALSE)
  openxlsx::freezePane(libro, hoja, firstActiveRow = 2L,
                       firstActiveCol = if (hoja == "Resumen") 1L else 3L)
}
fs::dir_create(fs::path_dir(RUTA_VISTA))
openxlsx::saveWorkbook(libro, RUTA_VISTA, overwrite = TRUE)
log_msg(sprintf("%d documentos, sin contradicciones y con %d avisos. Vista: %s",
                nrow(lista), length(avisos), fs::path_rel(RUTA_VISTA, here::here())),
        "INFO", ORIGEN)
