# =============================================================================
# probar_curaduria.R - prueba de las reglas de vigencia y avisos.
# -----------------------------------------------------------------------------
# No toca ningun archivo. Cada caso arma una declaracion en memoria y dice que tiene
# que pasar; el script termina con codigo 1 si alguno no se cumple.
# Uso, desde la raiz del repositorio:  Rscript tests/probar_curaduria.R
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
# El reparo que produce una expresion, o "" si no se detiene.
reparo <- function(expr) tryCatch({ force(expr); "" }, error = function(e) conditionMessage(e))

aviso <- list(texto = "Texto largo.", corto = "Texto corto.", fuentes = list(list(texto = "De aquí")))
estado_de <- function(v) avisos_de("prueba", vigencia_de("prueba", v), NULL)

cat("Reglas\n")
comprobar("sin declarar nada queda «Vigencia sin confirmar»",
          identical(vigencia_de("prueba", NULL)[["rotulo"]], "Vigencia sin confirmar"))
comprobar("vigente sin fuente se detiene",
          grepl("sin `fuente`", reparo(vigencia_de("prueba", list(estado = "vigente"))), fixed = TRUE))
comprobar("vigente con fuente pasa y no lleva aviso",
          length(estado_de(list(estado = "vigente", fuente = "Ley Chile"))) == 0L)
comprobar("sustituido sin decir por cuál se detiene",
          grepl("sin `sustituido_por`", reparo(vigencia_de("prueba", list(
            estado = "sustituido", fuente = "x"))), fixed = TRUE))
comprobar("sin efecto sin aviso se detiene",
          grepl("no trae `texto`", reparo(estado_de(list(estado = "sin_efecto"))), fixed = TRUE))
comprobar("un aviso sin fuentes se detiene",
          grepl("no trae `fuentes`", reparo(estado_de(list(
            estado = "sin_efecto", aviso = aviso[c("texto", "corto")]))), fixed = TRUE))
comprobar("anterior sin nombrar la ley se detiene",
          grepl("sin `rotulo`", reparo(vigencia_de("prueba", list(
            estado = "anterior", aviso = aviso))), fixed = TRUE))
comprobar("un estado inventado se detiene",
          grepl("fuera del dominio", reparo(vigencia_de("prueba", list(estado = "derogada"))), fixed = TRUE))
comprobar("la vigencia de un acto en dos archivos no se declara en uno solo",
          grepl("se declara en el grupo", reparo(vigencia_curada("b", list(vigencia = list(estado = "vigente")),
            list(g = list(miembros = list("a", "b"))))), fixed = TRUE))

comprobar("una norma mal escrita se detiene y la nombra",
          grepl("'ley_x'", reparo(revisar_claves(list(ley_x = list(anio = 2011)), "ley_xy")), fixed = TRUE))
comprobar("un campo mal escrito se detiene y lo nombra",
          grepl("'vigensia'", reparo(revisar_claves(list(a = list(vigensia = "x")), "a")), fixed = TRUE))
comprobar("un campo con su fuente pasa",
          !nzchar(reparo(revisar_claves(list(a = list(anio = 2011, fuente_anio = "x")), "a"))))
comprobar("una vigencia o una fuente escritas como texto suelto se detienen",
          grepl("`vigencia` va entre llaves", reparo(vigencia_de("prueba", "vigente")), fixed = TRUE) &&
            grepl("`fuentes`", reparo(estado_de(list(estado = "sin_efecto",
              aviso = c(aviso[c("texto", "corto")], list(fuentes = "Ley 1"))))), fixed = TRUE))

arts <- list(list(id = "art-1", texto = "Uno."), list(id = "art-2", texto = "Dos."))
de_articulo <- list(rotulo = "Cambió", texto = "Ya no rige.", fuentes = list(list(texto = "Decreto 1")))
comprobar("el aviso de un artículo queda en ese artículo y en ningún otro", {
  r <- avisar_articulos(arts, list("art-2" = de_articulo), "prueba")
  identical(r[[1]], arts[[1]]) && identical(r[[2]][["aviso"]][["texto"]], "Ya no rige.") && identical(r[[2]][["texto"]], "Dos.")
})
comprobar("el aviso de un artículo que no existe, o sin fuentes, se detiene",
          grepl("`art-9`", reparo(avisar_articulos(arts, list("art-9" = de_articulo), "prueba")), fixed = TRUE) &&
            grepl("no trae `fuentes`", reparo(avisar_articulos(arts, list("art-1" = de_articulo[c("rotulo", "texto")]), "prueba")), fixed = TRUE))

orientar <- function(estado = "no_es_norma", tipo = "orientacion", emisor = "Ministerio", fuente = "La portada")
  reparo(exigir_que_orienta("prueba", tipo, list(estado = estado), emisor, fuente))
comprobar("una orientación dice que no es una norma y quién la escribió, o se detiene",
          !nzchar(orientar()) && grepl("'no_es_norma'", orientar(estado = "vigente"), fixed = TRUE) &&
            grepl("quién lo publica", orientar(emisor = NULL), fixed = TRUE) &&
            grepl("`fuente_emisor`", orientar(fuente = NULL), fixed = TRUE))
comprobar("y una ley no puede decir que no es una norma",
          grepl("'no_es_norma'", orientar(tipo = "ley"), fixed = TRUE) &&
            !nzchar(orientar("vigente", "ley", NULL, NULL)))

# Dos normas en memoria: el aviso de la primera enlaza a la segunda.
dos <- function(texto = "Lo cambió la Ley 9.", enlaza = "ley_9", url = "ley_9.html#art-1") reparo(comprobar_enlaces(list(
  list(slug = "ley_8", tipo = "ley", numero = "8", avisos = list(list(rotulo = "Cambió", texto = texto,
    enlaza = enlaza, fuentes = list(list(texto = "Ley 9", url = url)))), articulos = list()),
  list(slug = "ley_9", tipo = "ley", numero = "9", articulos = list(list(id = "art-1"))))))
comprobar("un aviso que enlaza a una norma del sitio tiene que nombrarla",
          !nzchar(dos()) && grepl("no nombra a «Ley 9»", dos(texto = "Cambió."), fixed = TRUE) &&
            grepl("no es otra norma", dos(enlaza = "ley_10"), fixed = TRUE))
comprobar("quien modificó a una resolución es otra norma del sitio, y dice qué le hizo", {
  con <- function(norma) reparo(comprobar_enlaces(list(
    list(slug = "rex_1", modificada_por = list(list(norma = norma, cambio = "x", fuente = "y"))), list(slug = "rex_2"))))
  !nzchar(con("rex_2")) && grepl("'rex_3', que no es otra norma", con("rex_3"), fixed = TRUE) &&
    grepl("no trae `cambio`", reparo(leer_modificada_por(list(list(norma = "rex_2", fuente = "y")), "rex_1")), fixed = TRUE)
})
comprobar("una fuente del propio sitio lleva a una página y un artículo que existen",
          !nzchar(dos(url = "ley_9.html")) && !nzchar(dos(url = "https://www.bcn.cl/x")) &&
            all(vapply(c("ley_10.html", "ley_9.html#art-2", "ley_9"), function(u)
              grepl("que no está en el sitio", dos(url = u), fixed = TRUE), logical(1))))

ficha <- function(enlace = "https://www.junji.cl/x.pdf", indice = list(list(titulo = "Roles", pagina = 58L)))
  leer_solo_ficha(list(motivo = "Pide permiso.", paginas = 77L, indice = indice), enlace, "prueba")
comprobar("de un documento que no se puede reproducir va su índice, con las páginas, y el enlace es obligatorio",
          identical(ficha()[["texto"]], "Roles, página 58") && grepl("sin `enlace_oficial`", reparo(ficha(NULL)), fixed = TRUE) &&
            grepl("`paginas` e `indice`", reparo(ficha(indice = list())), fixed = TRUE))
comprobar("un enlace oficial es una dirección completa",
          identical(leer_enlace_oficial("https://www.junji.cl/x.pdf", "prueba"), "https://www.junji.cl/x.pdf") &&
            grepl("https://", reparo(leer_enlace_oficial("www.junji.cl", "prueba")), fixed = TRUE))

cat("Datos publicados\n")
normas <- lapply(sort(list.files(ruta_normas(), "[.]json$", full.names = TRUE)),
                 jsonlite::fromJSON, simplifyVector = FALSE)
estado <- vapply(normas, function(n) n[["vigencia"]][["estado"]], character(1))
sin_fuente <- vapply(normas, function(n)
  identical(n[["vigencia"]][["estado"]], "vigente") && is.null(n[["vigencia"]][["fuente"]]), logical(1))
con_aviso <- vapply(normas, function(n) any(vapply(n[["avisos"]], function(a)
  identical(a[["clase"]], "vigencia"), logical(1))), logical(1))
comprobar("el aviso de un documento que rige no cambia su vigencia y pide lo mismo que los demás", {
  rige <- vigencia_de("prueba", list(estado = "vigente", fuente = "x"))
  a <- avisos_de("prueba", rige, NULL, c(list(rotulo = "Hay plazo"), aviso))
  identical(a[[1]][["rotulo"]], "Hay plazo") && identical(a[[1]][["clase"]], "aviso_documento") &&
    grepl("sin `rotulo`", reparo(avisos_de("prueba", rige, NULL, aviso)), fixed = TRUE)
})
comprobar("ninguna norma dice «Vigente» sin fuente", !any(sin_fuente))
comprobar("toda norma sustituida, sin efecto o anterior trae su aviso",
          all(con_aviso[estado %in% ESTADOS_CON_AVISO]))
comprobar("y solo esas", !any(con_aviso[!estado %in% ESTADOS_CON_AVISO]))
orienta <- vapply(normas, function(n) n[["tipo"]] %in% TIPOS_QUE_ORIENTAN, logical(1))
con_ficha <- Filter(function(n) !is.null(n[["solo_ficha"]]), normas)
slugs_ficha <- vapply(con_ficha, function(n) n[["slug"]], character(1))
comprobar(sprintf("los que solo tienen ficha (%d) no traen su PDF ni su texto, y llevan al oficial", length(con_ficha)),
          length(con_ficha) > 0L && !any(fs::file_exists(ruta_normativa(paste0(slugs_ficha, ".pdf")))) &&
            !any(fs::dir_exists(ruta_insumos("ocr", slugs_ficha))) &&
            all(vapply(con_ficha, function(n) startsWith(n[["enlace_oficial"]], "https://") && length(n[["articulos"]]) == 1L &&
                         identical(n[["articulos"]][[1]][["id"]], "indice") && is.null(n[["pdf"]]), logical(1))))
enlazado <- vapply(normas, function(n) {
  html <- paste(readLines(ruta_sitio(paste0(n[["slug"]], ".html")), encoding = "UTF-8", warn = FALSE), collapse = "\n")
  destino <- if (is.null(n[["enlace_oficial"]])) paste0("pdf/", n[["pdf"]]) else n[["enlace_oficial"]]
  grepl(sprintf('href="%s">Ver el documento oficial', destino), html, fixed = TRUE) &&
    (startsWith(destino, "https") || fs::file_exists(ruta_sitio(destino)))
}, logical(1))
comprobar("cada página lleva a su documento oficial, y el que está en el sitio existe", all(enlazado))
en_el_sitio <- basename(fs::dir_ls(ruta_sitio("pdf"), glob = "*.pdf"))
comprobar("ningún PDF se publica sin que su página lo enlace", setequal(en_el_sitio,
          unlist(lapply(Filter(function(n) is.null(n[["enlace_oficial"]]), normas), function(n) n[["pdf"]]))))
comprobar("lo que orienta, y nada más, dice «No es una norma»", identical(orienta, unname(estado == "no_es_norma")))

cat(sprintf("\nfallas: %d\n", fallas))
if (fallas > 0L) quit(status = 1L)
