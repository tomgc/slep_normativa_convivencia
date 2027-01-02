# =============================================================================
# probar_secciones.R - la lectura de una circular larga o una orientación por sus
# secciones (10_utils/10_secciones.R): que corta donde dice la curaduría, que las notas al
# pie y las tablas quedan en su lugar, y que no se pierde ni se agrega una letra.
# -----------------------------------------------------------------------------
# Solo lee. Las páginas se miran en el sitio ya construido.
# Uso, desde la raíz del repositorio:  Rscript tests/probar_secciones.R
# =============================================================================

source(here::here("10_utils", "10_utils.R"))
instalar_si_falta(c("jsonlite", "stringi", "fs", "here", "pdftools"))
source(here::here("10_utils", "10_configuracion.R"))
# Dos funciones de 31: reunir las líneas de un párrafo y quitar lo que se repite en cada
# página. Se toman de ahí para no tener una copia que se desalinee.
for (e in parse(here::here("30_procesamiento", "31_extraer_texto.R"), encoding = "UTF-8"))
  if (is.call(e) && identical(e[[1]], as.name("<-")) && is.call(e[[3]]) &&
      identical(e[[3]][[1]], as.name("function"))) eval(e)
source(here::here("10_utils", "10_secciones.R"))

fallas <- 0L
comprobar <- function(caso, bien) {
  cat(sprintf("  %-5s %s\n", if (isTRUE(bien)) "PASA" else "FALLA", caso))
  if (!isTRUE(bien)) fallas <<- fallas + 1L
}
reparo <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))

cat("Reglas\n")
pag <- c("I. ALCANCE\n\nEsta circular rige para todos los establecimientos de la\n\n1 Nota uno.\n2 Nota dos, que\n\n  sigue.\n      1",
         "República1 y sus sostenedores (Dictamen N° 572).\n\n   2. DEBERES DE LOS\n      SOSTENEDORES\n\nDeben cumplir.3\n\n3 Nota tres.\n      2")
pedir <- function(...) utils::modifyList(list(notas = 3L, llamadas = list(
  list(pagina = 2L, nota = 1L, tras = "República"), list(pagina = 2L, nota = 3L, tras = "cumplir."),
  list(pagina = 2L, nota = 2L, tras = "N° 57")), secciones = list(
  list(id = "punto-i", pagina = 1L, titulo = "I. ALCANCE", etiqueta = "I. Alcance"),
  list(id = "punto-2", pagina = 2L, titulo = "2. DEBERES DE LOS SOSTENEDORES", etiqueta = "2. Deberes"))), list(...))
leer <- function(...) leer_por_secciones(NULL, pag, pedir(...), "prueba")
r <- segmentar_declaradas(leer(), pedir(), "prueba")
comprobar("corta en cada título, aunque venga en dos líneas",
          identical(vapply(r, function(s) s[["id"]], character(1)), c("punto-i", "punto-2")))
comprobar("un párrafo que cruza la página se une, y cada nota va al final de la sección que la llama", identical(r[[1]][["texto"]], paste(
  "I. ALCANCE", "Esta circular rige para todos los establecimientos de la República\u00b9 y sus sostenedores (Dictamen N° 57\u00b2).",
  "1 Nota uno.", "2 Nota dos, que sigue.", sep = "\n\n")))
comprobar("la última nota queda con su sección, y el número de página no está",
          identical(r[[2]][["texto"]], "2. DEBERES DE LOS SOSTENEDORES\n\nDeben cumplir.\u00b3\n\n3 Nota tres."))
comprobar("una nota que ninguna sección llama detiene la corrida, y una llamada que no está, también", {
  a <- pedir(); a$llamadas <- a$llamadas[-2]
  b <- pedir(); b$llamadas[[1]]$tras <- "Estado"
  grepl("llama a la nota 3", reparo(leer_por_secciones(NULL, pag, a, "prueba")), fixed = TRUE) &&
    grepl("la nota 1 no está después de «Estado»", reparo(leer_por_secciones(NULL, pag, b, "prueba")), fixed = TRUE) })
comprobar("«65-66» llama a las dos notas", identical(notas_que_llama(paste0("así", en_alto("65-66"), " y", en_alto("7"))), c(65L, 66L, 7L)))
comprobar("si el documento tiene otras notas que las declaradas, se detiene",
          grepl("tiene 3 notas al pie y declara 4", reparo(leer(notas = 4L)), fixed = TRUE))
comprobar("si un título no está en su página, se detiene y lo nombra", {
  s <- pedir(); s$secciones[[2]]$titulo <- "2. DERECHOS"
  grepl("«2. DERECHOS» no está en la página 2", reparo(leer_por_secciones(NULL, pag, s, "prueba")), fixed = TRUE) })
comprobar("un campo mal escrito, un `id` repetido o una sección sin etiqueta se detienen",
          grepl("'nota'", reparo(revisar_secciones(c(pedir(), list(nota = 1L)), "prueba")), fixed = TRUE) &&
            grepl("repetido", reparo(revisar_secciones(list(secciones = pedir()$secciones[c(1, 1)]), "prueba")), fixed = TRUE) &&
            grepl("`etiqueta`", reparo(revisar_secciones(list(secciones = list(pedir()$secciones[[1]][1:3])), "prueba")), fixed = TRUE))

tabla <- list(pagina = 1L, entre = list("Los derechos son:", "Fin."), celdas = list("Derecho Contenido", "de todos."))
normal <- "Los derechos son:\n Derecho     Contenido\n Estudiar en   La convivencia es\n paz           de todos.\nFin."
celdas <- "Los derechos son:\nDerecho Contenido\nEstudiar en\npaz\nLa convivencia es\nde todos.\nFin."
comprobar("una tabla se lee celda por celda", identical(
  strsplit(leer_tabla(normal, celdas, tabla, "prueba"), "\n\n", fixed = TRUE)[[1]][2:4],
  c("Derecho Contenido", "Estudiar en paz", "La convivencia es de todos.")))
comprobar("una línea que `une` sigue la celda anterior aunque empiece con mayúscula", identical(
  celdas_en_parrafos(c("El Consejo", "Escolar aprueba.", "Plazo"), list("Escolar aprueba.")), c("El Consejo Escolar aprueba.", "Plazo")))
comprobar("una línea con las palabras pegadas recupera sus espacios", identical(
  con_sus_espacios("ElReglamentoInternodebeactualizarsesiempre.", "x  El Reglamento Interno debe actualizarse siempre.   Art. 1"),
  "El Reglamento Interno debe actualizarse siempre."))
comprobar("y si las dos lecturas no traen las mismas letras, se detiene", grepl("las mismas letras",
  reparo(leer_tabla(normal, sub("paz", "par", celdas), tabla, "prueba")), fixed = TRUE))

cat("El corpus\n")
S <- leer_secciones()
comprobar(sprintf("hay documentos que se leen por sus secciones (%d)", length(S)), length(S) > 0L)
mostradas <- 0L; esperadas <- 0L
for (s in names(S)) {
  norma <- jsonlite::read_json(ruta_normas(paste0(s, ".json")))
  ids <- vapply(norma[["articulos"]], function(a) a[["id"]], character(1))
  declaradas <- vapply(S[[s]][["secciones"]], function(x) x[["id"]], character(1))
  comprobar(sprintf("%s: sus %d secciones, en orden", s, length(declaradas)), identical(setdiff(ids, "preambulo"), declaradas))
  # Las letras del PDF contra las publicadas. Fuera solo queda lo que se repite en cada
  # página, el número de página y el guion de una palabra cortada.
  paginas <- pdftools::pdf_text(ruta_normativa(paste0(s, ".pdf")))
  repetidos <- setdiff(detectar_repetidos(paginas), "#")
  limpias <- vapply(paginas, quitar_repetidos, character(1), repetidos = repetidos, USE.NAMES = FALSE)
  for (i in seq_along(limpias)) limpias[i] <- quitar_folio(limpias[i], i, S[[s]][["pies"]])
  letras <- function(x) letras_de(gsub("[-\u00ad\u200b]", "", sin_alto(stringi::stri_trans_nfc(paste(x, collapse = "")))))
  comprobar(sprintf("%s: las letras del PDF, ni una más ni una menos", s),
            identical(letras(limpias), letras(vapply(norma[["articulos"]], function(a) a[["texto"]], character(1)))))
  notas <- lapply(norma[["articulos"]], function(a) {
    b <- strsplit(a[["texto"]], "\n\n", fixed = TRUE)[[1]]
    llama <- notas_que_llama(a[["texto"]])
    suppressWarnings(as.integer(sub("^([0-9]+) .*$", "\\1", b[length(b) - rev(seq_along(llama)) + 1L]))) - llama
  })
  comprobar(sprintf("%s: sus %d notas, cada una al final de la sección que la llama", s, as.integer(S[[s]][["notas"]])),
            length(unlist(notas)) == as.integer(S[[s]][["notas"]]) && all(unlist(notas) %in% 0L))
  html <- paste(readLines(ruta_sitio(paste0(s, ".html")), encoding = "UTF-8", warn = FALSE), collapse = "\n")
  esperadas <- esperadas + sum(vapply(norma[["articulos"]], function(a) isTRUE(a[["transcrita"]]), logical(1)))
  mostradas <- mostradas + lengths(regmatches(html, gregexpr('data-pagefind-ignore(="")?>Transcripción sin revisar</p>', html)))
}
comprobar(sprintf("la parte que es un escaneo lo dice (%d)", esperadas), mostradas == esperadas)
marcas <- unlist(lapply(fs::dir_ls(ruta_normas(), glob = "*.json"), function(f)
  grep("[[seccion:", readLines(f, encoding = "UTF-8", warn = FALSE), fixed = TRUE)))
comprobar("ninguna marca de sección llega a los datos", length(marcas) == 0L)

cat(sprintf("\nfallas: %d\n", fallas))
if (fallas > 0L) quit(status = 1L)
