# =============================================================================
# probar_modificaciones.R - prueba de lo que se guardó de Ley Chile.
# -----------------------------------------------------------------------------
# Compara 20_insumos/curaduria/modificaciones_ley_chile.json con los siete PDF de
# 20_insumos/normativa_con_notas/, de dos formas: cada fecha del Diario Oficial que trae una
# nota está en los datos de esa norma, y cada nota que empieza en la línea del nombre de un
# artículo está en ese artículo. Las demás normas del archivo se leyeron en el sitio de Ley
# Chile y no tienen un PDF contra el cual compararlas. No escribe nada.
# Uso, desde la raiz del repositorio:  Rscript tests/probar_modificaciones.R
# =============================================================================

source(here::here("10_utils", "10_utils.R"))
instalar_si_falta(c("jsonlite", "fs", "here", "pdftools"))
source(here::here("10_utils", "10_configuracion.R"))
source(here::here("10_utils", "10_ley_chile.R"))

fallas <- 0L
comprobar <- function(caso, bien) {
  cat(sprintf("  %-5s %s\n", if (isTRUE(bien)) "PASA" else "FALLA", caso))
  if (!isTRUE(bien)) fallas <<- fallas + 1L
}

cat("Fechas de la ficha\n")
comprobar("la ficha actual", identical(
  fecha_de_ficha("Versión: Última Versión De : 01-JUL-2026", "version"), "2026-07-01"))
comprobar("la ficha antigua", identical(
  fecha_de_ficha(c("Fecha Publicación: 12-SEP-2009 | Fecha Promulgación: 17-AGO-2009",
                   "Tipo Versión: Única De : 12-SEP-2009"), "publicacion"), "2009-09-12"))
comprobar("un documento sin ficha no inventa una fecha",
          is.null(fecha_de_ficha("MATERIA: Revisión de mochilas", "version")))

comprobar("una versión anterior a la publicación no se muestra",
          !version_creible(list(version = "2016-03-03", publicada = "2016-04-02")) &&
            version_creible(list(version = "2016-04-02", publicada = "2016-04-02")) &&
            !version_creible(list(publicada = "2016-04-02")))

cat("El archivo\n")
DATOS <- leer_modificaciones()
comprobar(sprintf("se lee: %d normas y %d modificatorias", length(DATOS[["normas"]]),
                  length(DATOS[["modificatorias"]])), length(DATOS[["normas"]]) > 0L)
malo <- DATOS
malo[["normas"]][[1]][["articulos"]] <- list("art-1" = list("Ley 99.999, de 2099" = ""))
tmp <- tempfile(fileext = ".json")
jsonlite::write_json(malo, tmp, auto_unbox = TRUE)
comprobar("una modificatoria que no existe se detiene",
          inherits(try(leer_modificaciones(tmp), silent = TRUE), "try-error"))
unlink(tmp)

cat("En la norma\n")
norma <- list(slug = "ley_x", version = "2026-01-01",
              articulos = list(list(id = "art-1"), list(id = "art-2")))
declarado <- list(
  modificatorias = list("Ley 2, de 2020" = list(publicada = "2020-05-01", id_ley_chile = 2L),
                        "Ley 1, de 2010" = list(publicada = "2010-05-01")),
  normas = list(ley_x = list(id_ley_chile = 9L, version = "2026-01-01", articulos = list(
    "art-2" = list("Ley 2, de 2020" = "Art. 1", "Ley 1, de 2010" = "Art. 3")))))
r <- con_modificaciones(norma, declarado)
comprobar("quedan de la más antigua a la más nueva", identical(
  vapply(r[["articulos"]][[2]][["modificaciones"]], function(m) m[["norma"]], character(1)),
  c("Ley 1, de 2010", "Ley 2, de 2020")))
comprobar("la última es la más nueva",
          identical(ultima_modificacion(r[["articulos"]][[2]])[[1]][["norma"]], "Ley 2, de 2020"))
comprobar("un artículo sin cambios no dice nada", length(ultima_modificacion(r[["articulos"]][[1]])) == 0L)
otra <- norma; otra[["version"]] <- "2026-02-01"
comprobar("si el PDF es de otra versión, se detiene",
          inherits(try(con_modificaciones(otra, declarado), silent = TRUE), "try-error"))
ajeno <- declarado; names(ajeno[["normas"]][["ley_x"]][["articulos"]]) <- "art-9"
comprobar("si nombra un artículo que no existe, se detiene",
          inherits(try(con_modificaciones(norma, ajeno), silent = TRUE), "try-error"))
sin_datos <- setdiff(
  vapply(Filter(function(n) n[["tipo"]] %in% TIPOS_LEY_CHILE &&
                  !identical(n[["vigencia"]][["estado"]], "sustituido"),
                jsonlite::fromJSON(ruta_datos("catalogo.json"), simplifyVector = FALSE)[["normas"]]),
         function(n) n[["slug"]], character(1)),
  c(names(DATOS[["normas"]]), "ley_20370_general_educacion"))
comprobar(paste0("toda ley, decreto y código del sitio tiene sus datos",
                 if (length(sin_datos)) paste0(". Faltan ", paste(sin_datos, collapse = ", ")) else ""),
          length(sin_datos) == 0L)

cat("Contra los PDF con notas al margen\n")
# Una nota que sigue en la línea de abajo se junta con ella antes de buscar la fecha.
fechas_de_notas <- function(pdf) {
  texto <- gsub("[ \n\t]+", " ", paste(pdftools::pdf_text(pdf), collapse = "\n"))
  f <- unlist(regmatches(texto, gregexpr(
    "D\\. ?O\\. ?[0-9]{2}[./-][0-9]{2}[./-][0-9]{4}", texto, perl = TRUE)))
  f <- sub("^D\\. ?O\\. ?", "", f)
  unique(sprintf("%s-%s-%s", substr(f, 7, 10), substr(f, 4, 5), substr(f, 1, 2)))
}
pdfs <- sort(fs::dir_ls(ruta_insumos("normativa_con_notas"), glob = "*.pdf"))
comprobar("están los PDF con notas", length(pdfs) > 0L)
for (pdf in pdfs) {
  slug <- sub("[.]pdf$", "", basename(pdf))
  n <- DATOS[["normas"]][[slug]]
  primera <- trimws(strsplit(pdftools::pdf_text(pdf)[1], "\n", fixed = TRUE)[[1]])
  en_pdf <- fechas_de_notas(pdf)
  # Solo lo posterior a la norma: las notas anteriores dicen de qué ley viene el texto.
  en_pdf <- sort(en_pdf[en_pdf >= fecha_de_ficha(primera, "publicacion")])
  claves <- unique(unlist(lapply(n[["articulos"]], names)))
  en_datos <- c(unlist(n[["rectificada"]]), vapply(claves, function(k)
    DATOS[["modificatorias"]][[k]][["publicada"]], character(1)))
  faltan <- setdiff(en_pdf, en_datos)
  comprobar(sprintf("%s: %d fechas en el PDF, todas en los datos%s", slug, length(en_pdf),
                    if (length(faltan)) paste0(". Faltan ", paste(faltan, collapse = ", ")) else ""),
            length(en_pdf) > 0L && length(faltan) == 0L)
}


cat("Cada nota, en su artículo\n")
# Ley Chile pone cada nota a la altura del texto que cambió. Una que empieza en la línea
# «Artículo 42° A.-» habla de ese artículo, aunque al leer el sitio quede al final del
# párrafo anterior. Al revés no se puede comprobar: si dos notas caen juntas, la segunda
# baja, y a veces baja hasta el artículo siguiente. Esos casos se revisan leyendo la ley.
BAJARON <- c("dfl_1_estatuto_asistentes_educacion art-41-bis 2023-02-09" =
               "la Ley 21.544, artículo 3, número 2, dice «En el artículo 41»")
COLUMNA_NOTAS <- 440   # puntos desde la izquierda: de ahí a la derecha van las notas
compacto <- function(x) gsub("[^a-z0-9]+", "", tolower(stringi::stri_trans_general(x, "Latin-ASCII")))
# Una fila por artículo con nota en su primera línea: su identificador y la fecha.
notas_en_el_nombre <- function(pdf, articulos) {
  inicios <- substr(compacto(vapply(articulos, function(a) a[["texto"]], character(1))), 1L, 400L)
  filas <- list(); sigue <- 1L
  for (p in pdftools::pdf_data(pdf)) {
    nota <- p[["x"]] >= COLUMNA_NOTAS
    for (y in sort(unique(p[["y"]]))) {
      izquierda <- compacto(paste(p[["text"]][abs(p[["y"]] - y) <= 2 & !nota], collapse = ""))
      if (!grepl("^articulo[0-9a-z]", izquierda) || nchar(izquierda) < 12L) next
      cual <- which(startsWith(inicios, substr(izquierda, 1L, 400L)))
      cual <- c(cual[cual >= sigue], cual)[1]
      if (is.na(cual)) next
      sigue <- cual + 1L
      derecha <- p[nota & p[["y"]] >= y - 2 & p[["y"]] <= y + 60, ]
      # Empieza aquí si en esta misma línea nombra a la norma que modifica.
      primera <- paste(derecha[["text"]][derecha[["y"]] <= y + 2], collapse = " ")
      if (!grepl("^(Ley|Decreto|DTO|DFL|Rectificaci)", primera, ignore.case = TRUE)) next
      f <- regmatches(t <- paste(derecha[["text"]], collapse = " "),
                      regexpr("D\\. ?O\\. ?[0-9]{2}[.][0-9]{2}[.][0-9]{4}", t))
      if (length(f) == 0L) next
      f <- sub("^D\\. ?O\\. ?", "", f)
      filas[[length(filas) + 1L]] <- c(articulos[[cual]][["id"]],
        sprintf("%s-%s-%s", substr(f, 7, 10), substr(f, 4, 5), substr(f, 1, 2)))
    }
  }
  filas
}
for (pdf in pdfs) {
  slug <- sub("[.]pdf$", "", basename(pdf))
  n <- jsonlite::fromJSON(ruta_normas(paste0(slug, ".json")), simplifyVector = FALSE)
  filas <- notas_en_el_nombre(pdf, n[["articulos"]])
  desde <- fecha_de_ficha(trimws(strsplit(pdftools::pdf_text(pdf)[1], "\n", fixed = TRUE)[[1]]), "publicacion")
  fuera <- Filter(function(f) {
    d <- DATOS[["normas"]][[slug]]
    fechas <- vapply(names(d[["articulos"]][[f[1]]]), function(k) DATOS[["modificatorias"]][[k]][["publicada"]], character(1))
    f[2] >= desde && !f[2] %in% c(fechas, unlist(d[["rectificada"]])) &&
      is.na(BAJARON[paste(slug, f[1], f[2])])
  }, filas)
  comprobar(sprintf("%s: %d notas junto al nombre de un artículo, todas en ese artículo%s", slug, length(filas),
                    if (length(fuera)) paste0(". Fuera: ", paste(vapply(fuera, paste, "", collapse = " "), collapse = ", ")) else ""),
            length(fuera) == 0L)
}

cat("\nfallas: ", fallas, "\n", sep = "")
if (fallas > 0L) quit(status = 1L)
