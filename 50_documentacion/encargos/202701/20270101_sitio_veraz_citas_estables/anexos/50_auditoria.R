# =============================================================================
# 50_auditoria.R - segunda vía de las cifras del encargo: las vuelve a obtener leyendo el
# HTML construido y los datos de git, sin usar el código del proyecto que las produjo.
# Solo lee. Uso, desde la raíz:
#   Rscript --no-init-file <A>/50_auditoria.R [--plantar]
# Necesita 40_salidas/intermedios/sitio_base (el sitio de la línea base) y 40_salidas/sitio.
# --plantar cambia, en memoria, una palabra de un artículo y borra un identificador.
# =============================================================================
source("10_utils/10_locale.R")
asegurar_locale_utf8("50_auditoria.R")
stopifnot(requireNamespace("xml2", quietly = TRUE), requireNamespace("jsonlite", quietly = TRUE))
plantar <- "--plantar" %in% commandArgs(trailingOnly = TRUE)
PARTIDA <- "efc338d"
de_git <- function(ruta) jsonlite::fromJSON(
  paste(system2("git", c("show", paste0(PARTIDA, ":", ruta)), stdout = TRUE), collapse = "\n"), simplifyVector = FALSE)
de_hoy <- function(ruta) jsonlite::fromJSON(ruta, simplifyVector = FALSE)
plano <- function(x) gsub("[[:space:]]+", " ", trimws(x))

# 1. Cada artículo del sitio anterior: su dirección existe hoy y su texto visible es el mismo.
base <- "40_salidas/intermedios/sitio_base"; hoy <- "40_salidas/sitio"
cuerpos <- function(f) {
  nodos <- xml2::xml_find_all(xml2::read_html(f), "//div[starts-with(@id, 'cuerpo-')]")
  textos <- vapply(nodos, function(n) plano(paste(vapply(xml2::xml_find_all(n, ".//p | .//pre"),
                                                       xml2::xml_text, ""), collapse = " ")), "")
  stats::setNames(textos, sub("^cuerpo-", "", xml2::xml_attr(nodos, "id")))
}
ids <- function(f) xml2::xml_attr(xml2::xml_find_all(xml2::read_html(f), "//*[@id]"), "id")
slugs <- sub("[.]json$", "", basename(system2("git", c("ls-tree", "--name-only", PARTIDA, "40_salidas/datos/normas/"), stdout = TRUE)))
temas <- list.files(base, "^tema-.*[.]html$")
direcciones <- length(slugs) + length(temas)
perdidas <- sum(!file.exists(file.path(hoy, c(paste0(slugs, ".html"), temas))))
distintos <- 0L; comparados <- 0L; vacios <- 0L
for (s in slugs) {
  esperados <- vapply(de_git(paste0("40_salidas/datos/normas/", s, ".json"))[["articulos"]], function(a) a[["id"]], "")
  f <- file.path(hoy, paste0(s, ".html")); hay <- ids(f); nuevo <- cuerpos(f); viejo <- cuerpos(file.path(base, paste0(s, ".html")))
  if (plantar && s == slugs[1]) { hay <- setdiff(hay, esperados[1]); nuevo[1] <- paste0(nuevo[1], " palabra") }
  direcciones <- direcciones + length(esperados)
  perdidas <- perdidas + sum(!esperados %in% hay)
  comunes <- intersect(names(viejo), names(nuevo)); comparados <- comparados + length(comunes)
  vacios <- vacios + sum(!nzchar(viejo[comunes]))
  distintos <- distintos + sum(viejo[comunes] != nuevo[comunes])
}
cat("direcciones: ", direcciones, " | perdidas: ", perdidas, " | textos comparados: ", comparados,
    " | vacios: ", vacios, " | distintos: ", distintos, "\n", sep = "")

# 2. Relaciones: totales y por tipo, antes y ahora.
contar <- function(x) { r <- x[["relaciones"]]; t <- vapply(r, function(k) k[["tipo"]], ""); c(total = length(t), remision = sum(grepl("remision", t))) }
a <- contar(de_git("40_salidas/datos/relaciones.json")); h <- contar(de_hoy("40_salidas/datos/relaciones.json"))
cat("relaciones: ", a[1], " a ", h[1], " | remision: ", a[2], " a ", h[2], "\n", sep = "")

# 3. Qué campos de la curaduría cambiaron, hoja por hoja.
hojas <- function(x, ruta = "") if (!is.list(x)) stats::setNames(paste(x, collapse = "|"), ruta) else
  do.call(c, lapply(seq_along(x), function(i) hojas(x[[i]], paste0(ruta, "/", if (is.null(names(x))) i else names(x)[i]))))
u <- hojas(de_git("20_insumos/curaduria/metadatos_curados.json")); v <- hojas(de_hoy("20_insumos/curaduria/metadatos_curados.json"))
todas <- union(names(u), names(v)); cambia <- todas[is.na(u[todas]) | is.na(v[todas]) | u[todas] != v[todas]]
campos <- sort(unique(sub("^(/(normas|grupos_acto)/[^/]+/[^/]+).*$", "\\1", sub("^(/[^/]+)/[0-9]+$", "\\1", cambia))))
cat("curaduria, campos tocados: ", length(campos), "\n", paste0("  ", campos, "\n"), sep = "")
