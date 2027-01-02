# =============================================================================
# probar_anclas.R - prueba de la regla que congela las anclas publicadas.
# -----------------------------------------------------------------------------
# No toca ningun archivo: trabaja en memoria sobre una norma real del corpus y
# sobre casos armados. Cada caso dice que tiene que pasar; el script termina con
# codigo 1 si alguno no se cumple.
# Uso, desde la raiz del repositorio:  Rscript tests/probar_anclas.R
# =============================================================================

source(here::here("10_utils", "10_utils.R"))
instalar_si_falta(c("jsonlite", "stringi", "fs", "here"))
source(here::here("10_utils", "10_configuracion.R"))
source(here::here("10_utils", "10_anclas.R"))

NORMA_DE_PRUEBA <- "ley_21809_convivencia_educativa"   # la que tiene articulos repetidos

fallas <- 0L
comprobar <- function(caso, bien) {
  cat(sprintf("  %-5s %s\n", if (isTRUE(bien)) "PASA" else "FALLA", caso))
  if (!isTRUE(bien)) fallas <<- fallas + 1L
}
ids <- function(segs) vapply(segs, function(s) s[["id"]], character(1))

lista  <- leer_anclas_publicadas(ruta_datos("anclas_publicadas.json"))
norma  <- jsonlite::fromJSON(ruta_normas(paste0(NORMA_DE_PRUEBA, ".json")), simplifyVector = FALSE)
previas <- lista[["normas"]][[NORMA_DE_PRUEBA]]
bases <- setNames(vapply(previas, function(p) p[["base"]], character(1)),
                  vapply(previas, function(p) p[["id"]], character(1)))

# Los segmentos como los entrega la segmentacion: con la base y con el sufijo que
# sale de CONTAR, que es lo que esta regla existe para no heredar.
como_segmentador <- function(articulos, base) {
  vistos <- character(0)
  lapply(seq_along(articulos), function(k) {
    id <- base[k]
    if (id %in% vistos) id <- paste0(id, "-", sum(vistos == id) + 1L)
    vistos <<- c(vistos, base[k])
    list(id = id, base = base[k], texto = articulos[[k]][["texto"]])
  })
}
arts <- norma[["articulos"]]
base <- unname(bases[ids(arts)])
repetida <- names(which.max(table(base)))
cat("Norma de prueba: ", NORMA_DE_PRUEBA, " (", length(arts), " segmentos; «", repetida,
    "» aparece ", sum(base == repetida), " veces)\n", sep = "")

# 1. Sin cambios, nada se mueve.
r <- congelar_anclas(como_segmentador(arts, base), previas)
comprobar("sin cambios, los mismos identificadores",
          identical(ids(r[["segs"]]), ids(arts)) && length(r[["nuevas"]]) == 0L &&
            length(r[["perdidas"]]) == 0L)

# 2. Un articulo agregado antes que los repetidos: la cuenta se corre, las anclas no.
nuevo <- list(list(texto = "Artículo nuevo de prueba, que no estaba en la ley publicada."))
lugar <- which(base == repetida)[1]
arts2 <- append(arts, nuevo, after = lugar); base2 <- append(base, repetida, after = lugar)
seg2 <- como_segmentador(arts2, base2)
corridas <- sum(ids(seg2)[-(lugar + 1L)] != ids(arts))
r2 <- congelar_anclas(seg2, previas)
comprobar(sprintf("el caso plantado es real: sin la regla cambiarían %d", corridas), corridas > 0L)
comprobar("un artículo agregado no cambia ninguna ancla",
          identical(ids(r2[["segs"]])[-(lugar + 1L)], ids(arts)))
comprobar("el artículo agregado recibe una que nadie tenía",
          length(r2[["nuevas"]]) == 1L && !r2[["nuevas"]][[1]][["id"]] %in% names(bases))

# 3. El texto se lee mejor (se quitan palabras): siguen siendo los mismos.
arts3 <- lapply(arts, function(a) { a[["texto"]] <- sub("^(.{30}).{12}", "\\1", a[["texto"]]); a })
r3 <- congelar_anclas(como_segmentador(arts3, base), previas)
comprobar("un texto corregido conserva su ancla",
          identical(ids(r3[["segs"]]), ids(arts)) && length(r3[["perdidas"]]) == 0L)

# 4. Un articulo que desaparece se nombra, y la corrida completa se detiene.
sin <- which(base == repetida)[2]
r4 <- congelar_anclas(como_segmentador(arts[-sin], base[-sin]), previas)
comprobar(sprintf("un artículo borrado se nombra (#%s)", ids(arts)[sin]),
          identical(r4[["perdidas"]], ids(arts)[sin]))
comprobar("y los demás no se mueven", identical(ids(r4[["segs"]]), ids(arts)[-sin]))
detiene <- function(normas, paginas) tryCatch({
  aplicar_anclas_publicadas(normas, paginas, list(
    paginas = NORMA_DE_PRUEBA, normas = setNames(list(previas), NORMA_DE_PRUEBA))); ""
}, error = function(e) conditionMessage(e))
n_de <- function(segs) list(list(slug = NORMA_DE_PRUEBA, articulos = segs))
m <- detiene(n_de(como_segmentador(arts[-sin], base[-sin])), NORMA_DE_PRUEBA)
comprobar("la corrida se detiene y dice cuál falta", grepl(paste0("#", ids(arts)[sin]), m, fixed = TRUE))
comprobar("también si falta una página", grepl("página que ya no se genera",
  detiene(n_de(como_segmentador(arts, base)), character(0)), fixed = TRUE))
comprobar("y no se detiene cuando está todo",
          identical(detiene(n_de(como_segmentador(arts, base)), NORMA_DE_PRUEBA), ""))

# 5. Un identificador publicado no se reutiliza para otro articulo.
pub <- list(list(id = "art-1", base = "art-1", inicio = "articulo1uno"),
            list(id = "art-1-2", base = "art-1", inicio = "articulo1dos"))
r5 <- congelar_anclas(list(list(id = "art-1", base = "art-1", texto = "Artículo 1 dos"),
                           list(id = "art-1-2", base = "art-1", texto = "Algo muy distinto y mucho más largo")),
                      pub)
comprobar("una ancla publicada no pasa a otro artículo",
          identical(ids(r5[["segs"]]), c("art-1-2", "art-1-3")) && identical(r5[["perdidas"]], "art-1"))

# 6. Un trozo muy corto con el mismo numero no le quita el ancla al articulo verdadero,
#    aunque el texto de este haya cambiado en la misma corrida.
corto <- list(list(texto = "Artículo 1.-"))
arts6 <- append(arts3, corto, after = lugar - 1L); base6 <- append(base, repetida, after = lugar - 1L)
r6 <- congelar_anclas(como_segmentador(arts6, base6), previas)
comprobar("un trozo corto no se queda con el ancla de un artículo",
          identical(ids(r6[["segs"]])[-lugar], ids(arts)) && length(r6[["nuevas"]]) == 1L)

# 7. Un articulo que pasa a numerarse como transitorio, con el mismo texto.
base7 <- base; base7[length(base7)] <- paste0(base7[length(base7)], "-transitorio")
r7 <- congelar_anclas(como_segmentador(arts, base7), previas)
comprobar("un artículo que cambia de numeración conserva su ancla",
          identical(ids(r7[["segs"]]), ids(arts)) && length(r7[["movidas"]]) == 1L)

# 8. Un escaneo que trae antes la resolucion que lo aprueba: cada pagina se cita por el
#    numero que lleva impreso, y las de la resolucion tienen el suyo.
cur <- jsonlite::read_json(ruta_insumos("curaduria", "metadatos_curados.json"))[["normas"]]
for (s in names(Filter(function(n) !is.null(n[["paginas_de_resolucion"]]), cur))) {
  paginas <- jsonlite::read_json(ruta_normas(paste0(s, ".json")))[["articulos"]]
  ultima <- vapply(paginas, function(a) tail(strsplit(trimws(a[["texto"]]), "\n", fixed = TRUE)[[1]], 1L), "")
  con_numero <- grepl("^[0-9]+$", ultima) & !startsWith(ids(paginas), "ocr-resolucion-")
  comprobar(sprintf("%s: las %d páginas con número impreso llevan ese número", s, sum(con_numero)),
            sum(con_numero) > length(paginas) / 2 &&
              identical(ids(paginas)[con_numero], sprintf("ocr-pagina-%03d", as.integer(ultima[con_numero]))))
  comprobar(sprintf("%s: y las %d de la resolución van primero", s, cur[[s]][["paginas_de_resolucion"]]),
            identical(which(startsWith(ids(paginas), "ocr-resolucion-")), seq_len(cur[[s]][["paginas_de_resolucion"]])))
}

cat(sprintf("\nfallas: %d\n", fallas))
if (fallas > 0L) quit(status = 1L)
