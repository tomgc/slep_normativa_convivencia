# =============================================================================
# probar_servicio_local.R - prueba de los textos que rigen solo en los Servicios Locales.
# -----------------------------------------------------------------------------
# Compara, artículo por artículo, el texto general con el que Ley Chile guarda aparte. Lo
# que declara la curaduría tiene que ser justo lo que cambia: si un archivo nuevo trae
# otro artículo distinto, aquí se nota. No escribe nada, y usa los textos que dejó la
# última corrida.
# Uso, desde la raiz del repositorio:  Rscript tests/probar_servicio_local.R
# =============================================================================

source(here::here("10_utils", "10_utils.R"))
instalar_si_falta(c("jsonlite", "stringi", "fs", "here"))
source(here::here("10_utils", "10_configuracion.R"))
source(here::here("10_utils", "10_curaduria.R"))

fallas <- 0L
comprobar <- function(caso, bien) {
  cat(sprintf("  %-5s %s\n", if (isTRUE(bien)) "PASA" else "FALLA", caso))
  if (!isTRUE(bien)) fallas <<- fallas + 1L
}
reparo <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))

cat("Reglas\n")
a <- function(base, texto) list(id = base, base = base, etiqueta = base, es_articulo = TRUE, texto = texto)
general <- list(a("art-1", "Uno."), a("art-2", "Dos."))
suyos   <- list(a("art-1", "Uno, distinto."), a("art-1-bis", "Uno bis."), a("art-2", "Dos."))
con     <- function(k) setNames(list(list(fuentes = list(list(texto = "Ley X")))), k)
r <- agregar_servicio_local(general, suyos, con("art-1"), "prueba")
comprobar("el segundo texto va junto al general, que no cambia",
          identical(r[[1]][["texto"]], "Uno.") && identical(r[[1]][["servicio_local"]][["texto"]], "Uno, distinto."))
comprobar("y dice si trae un cambio posterior al traspaso", is.null(r[[1]][["servicio_local"]][["incluye"]]) &&
  identical(agregar_servicio_local(general, suyos, list("art-1" = list(
    incluye = "Ley Y", fuentes = list(list(texto = "Ley X")))), "prueba")[[1]][["servicio_local"]][["incluye"]], "Ley Y"))
r <- agregar_servicio_local(general, suyos, con("art-1-bis"), "prueba")
comprobar("un artículo que solo existe ahí entra en su lugar", identical(
  vapply(r, function(x) x[["id"]], character(1)), c("art-1", "art-1-bis", "art-2")) &&
    isTRUE(r[[2]][["servicio_local"]][["solo"]]))
comprobar("declarar uno que dice lo mismo se detiene",
          grepl("dicen lo mismo", reparo(agregar_servicio_local(general, suyos, con("art-2"), "prueba"))))
comprobar("declarar uno que no está se detiene",
          grepl("no está una sola vez", reparo(agregar_servicio_local(general, suyos, con("art-9"), "prueba"))))
comprobar("sin decir de dónde consta se detiene", grepl("no trae `fuentes`", fixed = TRUE, reparo(
  agregar_servicio_local(general, suyos, list("art-1" = list(fuentes = list())), "prueba"))))

cat("El corpus\n")
curaduria <- jsonlite::fromJSON(ruta_insumos("curaduria", "metadatos_curados.json"),
                                simplifyVector = FALSE)[["normas"]]
declaradas <- Filter(function(n) !is.null(n[["servicio_local"]][["articulos"]]), curaduria)
pdfs <- sub("_servicio_local[.]pdf$", "", basename(fs::dir_ls(ruta_insumos("normativa_servicio_local"), glob = "*.pdf")))
comprobar("cada PDF tiene su declaración, y al revés", setequal(pdfs, names(declaradas)))

# El articulado de un texto, como bloques que empiezan en un encabezado. Basta para
# comparar: lo que importa es qué artículos difieren, no cómo se llaman sus anclas.
articulado <- function(ruta) {
  b <- strsplit(paste(readLines(ruta, warn = FALSE), collapse = "\n"), "\n\n", fixed = TRUE)[[1]]
  grupo <- cumsum(grepl(REGEX_ENCABEZADO_ARTICULO, b, perl = TRUE))
  vapply(split(b, grupo), function(x) plano(paste(x, collapse = "")), character(1), USE.NAMES = FALSE)
}
for (s in names(declaradas)) {
  g <- articulado(ruta_salidas("intermedios", "texto", paste0(s, ".txt")))
  l <- articulado(ruta_salidas("intermedios", "texto_servicio_local", paste0(s, "_servicio_local.txt")))
  # Junta los que solo difieren en dónde se cortó: los mismos textos, unidos de a dos.
  pares <- function(x) paste0(x[-length(x)], x[-1])
  distintos <- sum(!l %in% c(g, pares(g)))
  n <- length(declaradas[[s]][["servicio_local"]][["articulos"]])
  comprobar(sprintf("%s: cambian %d artículos y se declaran %d", s, distintos, n), distintos == n)
  pagina <- jsonlite::fromJSON(ruta_normas(paste0(s, ".json")), simplifyVector = FALSE)[["articulos"]]
  con_dos <- vapply(Filter(function(x) !is.null(x[["servicio_local"]]), pagina), function(x) x[["id"]], character(1))
  comprobar(sprintf("%s: el sitio los muestra (%s)", s, paste(con_dos, collapse = ", ")), length(con_dos) == n)
}
comprobar("el Estatuto Docente avisa que no los muestra", any(vapply(
  jsonlite::fromJSON(ruta_normas("dfl_1_estatuto_asistentes_educacion.json"), simplifyVector = FALSE)[["avisos"]],
  function(x) identical(x[["clase"]], "servicio_local"), logical(1))))

cat("\nfallas: ", fallas, "\n", sep = "")
if (fallas > 0L) quit(status = 1L)
