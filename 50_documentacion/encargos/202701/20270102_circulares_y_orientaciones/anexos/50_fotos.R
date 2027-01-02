# =============================================================================
# 50_fotos.R - una imagen de cada lugar que la FASE R pide mirar.
# Abre el sitio ya construido en Chrome sin ventana y guarda lo que se ve en pantalla, en
# ancho de escritorio, desde el artículo que se nombra (sin artículo, desde arriba).
# Solo escribe en la carpeta que se le da. Uso, desde la raíz del repositorio:
#   Rscript --no-init-file <A>/50_fotos.R 40_salidas/intermedios/fotos
# Salida: una línea por imagen, `<imagen> | <título de la página> | <artículo que se ve>`, y
# `imágenes: 36 | sin encontrar: 0`. Código 1 si un artículo no está.
# =============================================================================
source("10_utils/10_locale.R")
asegurar_locale_utf8("50_fotos.R")
carpeta <- commandArgs(trailingOnly = TRUE)[1]
stopifnot(!is.na(carpeta), requireNamespace("chromote", quietly = TRUE),
          file.exists("40_salidas/sitio/index.html"))
dir.create(carpeta, showWarnings = FALSE, recursive = TRUE)
LUGARES <- c(
  "index.html",
  "acerca.html#qué-significa-cada-aviso",
  "acerca.html#documentos-de-los-que-solo-está-la-ficha",
  "indice-tipo.html#orientación",
  "tema-violencia-y-acoso-escolar.html#orientan",
  "dto_24_consejos_escolares.html#art-2",
  "dto_24_consejos_escolares.html#art-5",
  "ley_21809_convivencia_educativa.html#art-5",
  "ley_19979_jornada_escolar_completa.html#art-10",
  "ley_21057_entrevistas_ninez.html#art-32",
  "rex_852_reglamentos_internos.html",
  "rex_808_revision_mochilas.html",
  "dictamen_075_situacion_economica.html",
  "circular_586_autismo.html",
  "circular_586_autismo.html#punto-iv",
  "circular_586_tea.html",
  "circular_707_no_discriminacion.html",
  "circular_707_no_discriminacion.html#punto-iv-4-2",
  "circular_707_no_discriminacion.html#punto-iv-4-2-c",
  "rex_860_reglamentos_parvularia.html",
  "rex_860_reglamentos_parvularia.html#ocr-pagina-009",
  "rex_860_reglamentos_parvularia.html#ocr-pagina-010",
  "rex_860_reglamentos_parvularia.html#ocr-pagina-016",
  "rex_860_reglamentos_parvularia.html#ocr-pagina-017",
  "rex_860_reglamentos_parvularia.html#ocr-pagina-025",
  "rex_860_reglamentos_parvularia.html#ocr-pagina-027",
  "rex_594_salidas_pedagogicas_parvularia.html#ocr-pagina-003",
  "circular_193_estudiantes_embarazadas.html",
  "circular_193_estudiantes_embarazadas.html#ocr-pagina-013",
  "orientacion_ley_21809.html",
  "orientacion_ley_21809.html#expulsiones",
  "orientacion_ley_21809.html#salud-mental-en-el-plan",
  "protocolo_junji_vulneracion_derechos.html",
  "protocolo_junji_maltrato_infantil.html",
  "orientacion_desregulacion_autismo.html",
  "orientacion_desregulacion_autismo.html#punto-1-3")

options(chromote.timeout = 60)
if (identical(unname(Sys.info()[["effective_user"]]), "root"))
  chromote::set_chrome_args(c(chromote::default_chrome_args(), "--no-sandbox"))
source("tests/servidor_local.R")
servidor <- levantar_servidor("40_salidas/sitio")
b <- chromote::ChromoteSession$new(width = 1280, height = 900)
ver <- function(js) b$Runtime$evaluate(js, returnByValue = TRUE)$result$value
sin <- 0L
for (i in seq_along(LUGARES)) {
  ancla <- if (grepl("#", LUGARES[i])) sub("^[^#]*#", "", LUGARES[i]) else ""
  b$Page$navigate("about:blank"); Sys.sleep(0.2)
  b$Page$navigate(paste0(servidor$base, utils::URLencode(LUGARES[i]))); Sys.sleep(1.5)
  esta <- ancla == "" || isTRUE(ver(sprintf("(() => { const e = document.getElementById(%s); if (!e) return false; e.scrollIntoView(); return true; })()",
                                            jsonlite::toJSON(ancla, auto_unbox = TRUE))))
  if (!esta) sin <- sin + 1L
  Sys.sleep(0.5)
  nombre <- sprintf("%02d_%s.png", i, gsub("[^a-z0-9_]+", "_", chartr("áéíóú", "aeiou", sub("[.]html", "", LUGARES[i]))))
  writeBin(jsonlite::base64_dec(b$Page$captureScreenshot(format = "png")$data), file.path(carpeta, nombre))
  cat(nombre, " | ", ver("document.title"), " | ", if (!esta) "no está" else if (ancla == "") "arriba" else ancla, "\n", sep = "")
}
invisible(b$close()); detener_servidor(servidor$pid)
cat("imágenes: ", length(LUGARES), " | sin encontrar: ", sin, "\n", sep = "")
quit(status = as.integer(sin > 0L))
