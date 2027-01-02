# =============================================================================
# probar_encabezados.R - prueba de que los artículos se reconocen y se nombran bien.
# -----------------------------------------------------------------------------
# Primero los casos armados, uno por cada forma de escribir un encabezado que trae el
# corpus. Después el corpus: ningún encabezado que empiece un párrafo puede quedar dentro
# del artículo anterior, porque entonces no se puede citar. No escribe nada.
# No mira los artículos que una ley transcribe a mitad de un párrafo, como el 7° bis del
# Estatuto Docente en la Ley 19.979: siguen dentro del artículo que los trae, y se citan en
# la norma a la que pertenecen.
# Uso, desde la raiz del repositorio:  Rscript tests/probar_encabezados.R
# =============================================================================

source(here::here("10_utils", "10_utils.R"))
instalar_si_falta(c("jsonlite", "stringi", "fs", "here"))
source(here::here("10_utils", "10_configuracion.R"))
source(here::here("10_utils", "10_ley_chile.R"))

fallas <- 0L
comprobar <- function(caso, bien) {
  cat(sprintf("  %-5s %s\n", if (isTRUE(bien)) "PASA" else "FALLA", caso))
  if (!isTRUE(bien)) fallas <<- fallas + 1L
}

# ---- Casos ------------------------------------------------------------------
# Texto de un bloque -> lo que se captura: número, sufijo y «transitorio». NULL si no es
# un encabezado.
cat("Formas de encabezado\n")
captura <- function(x) {
  m <- regmatches(x, regexec(REGEX_ENCABEZADO_ARTICULO, x, perl = TRUE))[[1]]
  if (length(m) == 0L) NULL else m[-1]
}
CASOS <- list(
  list("Artículo 5.- Los establecimientos",        c("5", "", "")),
  list("Artículo 1° Este Reglamento regula",       c("1", "", "")),
  list("Artículo 16 B.- Se entenderá",             c("16", "B", "")),
  list("Artículo 18 Ñ.- La mentoría",              c("18", "\u00d1", "")),
  list("Artículo 18 Z bis.- Los",                  c("18", "Z bis", "")),
  list("Artículo 211-B bis.- En caso",             c("211", "-B bis", "")),
  list("Artículo 54-1.- Control",                  c("54", "-1", "")),
  list("Artículo 12 sexies.- El",                  c("12", "sexies", "")),
  list("Artículo vigésimo primero.- Los",          c("vigésimo primero", "", "")),
  list("Artículo Primero Transitorio.- Los",       c("Primero", "", "Transitorio")),
  list("ARTÍCULO DÉCIMO TRANSITORIO.- El",         c("DÉCIMO", "", "TRANSITORIO")),
  list("Artículo transitorio La primera",          c("transitorio", "", "")),
  list("\"Artículo 16 J.- El reglamento",          c("16", "J", "")),
  list("ART. 161 - A. Se castigará",               c("161", "- A", "")),
  list("ART. 401 BIS Las lesiones",                c("401", "BIS", "")),
  list("ART. 368 bis A. La circunstancia",         c("368", "bis A", "")),
  list("ART. 135",                                 c("135", "", "")),
  # Lo que NO es un encabezado, aunque se parezca.
  list("Artículo 5° de la ley N° 20.370",          NULL),
  list("Artículo 12 de la Constitución",           NULL),
  list("Artículo 134 -en cuanto se refiere a la",  NULL),
  list("Artículos transitorios",                   NULL))
for (k in CASOS) comprobar(k[[1]], identical(captura(k[[1]]), k[[2]]))
comprobar("«séptimo» es 7, «trigésimo octavo» es 38 y «único» no es un número",
          numero_de_ordinal("séptimo") == 7L && numero_de_ordinal("trigésimo octavo") == 38L &&
            is.na(numero_de_ordinal("único")))

# ---- Corpus -----------------------------------------------------------------
cat("El corpus\n")
normas <- lapply(fs::dir_ls(ruta_normas(), glob = "*.json"), jsonlite::fromJSON, simplifyVector = FALSE)
con_articulos <- Filter(function(n) n[["tipo"]] %in% TIPOS_LEY_CHILE &&
                          identical(n[["origen_texto"]], "capa_texto_pdf"), normas)

# Empieza como un artículo, pero el patrón no lo reconoció y quedó dentro del anterior.
PARECE <- "^[ \t]*[\"\u201c\u00ab(]?[ \t]*(?:ART[IÍ]CULO|Art[ií]culo|ART\\.|Art\\.)[ \t]*[0-9°ºA-Za-záéíóúÁÉÍÓÚ]"
escondidos <- unlist(lapply(con_articulos, function(n) unlist(lapply(n[["articulos"]], function(a) {
  b <- strsplit(a[["texto"]], "\n\n", fixed = TRUE)[[1]]
  if (isTRUE(a[["es_articulo"]])) b <- b[-1]
  # El control del Tribunal Constitucional, al final de una ley, enumera artículos.
  control <- grep("^[ \t]*Tribunal Constitucional", b)
  if (length(control) > 0L) b <- b[seq_len(control[1] - 1L)]
  b <- b[grepl(PARECE, b, perl = TRUE) & !grepl(REGEX_SECCION_TRANSITORIA, b, perl = TRUE)]
  if (length(b) == 0L) NULL else sprintf("%s#%s: %s", n[["slug"]], a[["id"]], substr(b, 1L, 70L))
}))))
comprobar(sprintf("ningún encabezado sin reconocer al comienzo de un párrafo (%d)", length(escondidos)),
          length(escondidos) == 0L)
if (length(escondidos) > 0L) cat(paste0("        ", escondidos), sep = "\n")

# En un decreto o un texto refundido, la numeración no salta: si falta un número, hay un
# artículo que no se leyó. Las leyes no entran: citan artículos de otras.
faltan <- unlist(lapply(con_articulos, function(n) {
  if (!n[["tipo"]] %in% c("dfl", "dto")) return(NULL)
  ids <- vapply(n[["articulos"]], function(a) a[["id"]], character(1))
  lapply(c("^art-([0-9]+)$", "^art-([0-9]+)-transitorio$"), function(p) {
    hay <- as.integer(sub(p, "\\1", grep(p, ids, value = TRUE)))
    f <- setdiff(seq_len(max(c(0L, hay))), hay)
    if (length(f) == 0L) NULL else sprintf("%s: %s", n[["slug"]], paste(f, collapse = ", "))
  })
}))
comprobar("la numeración de los decretos y textos refundidos no salta", length(faltan) == 0L)
if (length(faltan) > 0L) cat(paste0("        ", faltan), sep = "\n")

# La nota al margen de Ley Chile dentro del texto: «Ley 21040 Art. 78 D.O. 24.11.2017».
notas <- unlist(lapply(con_articulos, function(n) vapply(n[["articulos"]], function(a)
  lengths(regmatches(a[["texto"]], gregexpr("D\\. ?O\\. ?[0-9]{2}[.][0-9]{2}[.][0-9]{4}", a[["texto"]]))),
  integer(1))))
comprobar(sprintf("ninguna nota al margen dentro del texto (%d)", sum(notas)), sum(notas) == 0L)

# Desde el título «Artículos transitorios», todo artículo lo dice en su nombre: hay dos
# artículos 1, y solo uno es permanente.
sin_decirlo <- unlist(lapply(con_articulos, function(n) {
  desde <- FALSE; malos <- character(0)
  for (a in n[["articulos"]]) {
    if (desde && !grepl("transitori", a[["etiqueta"]], ignore.case = TRUE)) malos <- c(malos, a[["id"]])
    b <- strsplit(a[["texto"]], "\n\n", fixed = TRUE)[[1]]
    if (any(grepl(REGEX_SECCION_TRANSITORIA, b, perl = TRUE))) desde <- TRUE
  }
  if (length(malos) == 0L) NULL else sprintf("%s: %s", n[["slug"]], paste(malos, collapse = ", "))
}))
comprobar("todo artículo transitorio dice que lo es", length(sin_decirlo) == 0L)
if (length(sin_decirlo) > 0L) cat(paste0("        ", sin_decirlo), sep = "\n")

cat("\nfallas: ", fallas, "\n", sep = "")
if (fallas > 0L) quit(status = 1L)
