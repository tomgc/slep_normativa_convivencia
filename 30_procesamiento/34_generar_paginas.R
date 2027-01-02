# =============================================================================
# 34_generar_paginas.R
# -----------------------------------------------------------------------------
# Proposito: JSON -> .qmd en 40_salidas/sitio_src/. Genera una pagina por norma
#            (ficha + articulos anclados), la home con el buscador, tres indices
#            (tipo, tema, anio) y la pagina institucional. Copia ademas
#            _quarto.yml y las plantillas de 34_plantillas_sitio/.
#
# COMO SE VE lo deciden la guia de estilo grafico del Area y
# 34_plantillas_sitio/estilo.css. Aqui se escriben palabras completas, sin punto
# medio ni raya como separador, y con mayuscula despues de dos puntos. Lo comprueba
# tests/medir_interfaz.R.
#
# LOS .qmd NO SE EDITAN A MANO. Este script los reescribe enteros en cada
# corrida y 40_salidas/sitio_src/ esta en .gitignore. Editar uno es trabajo que
# el siguiente run_all() borra sin avisar.
#
# El texto legal se emite como HTML CRUDO, no como Markdown. En Markdown un "*"
# de nota, un "_" o un "#" del original se interpretan como marcado y el
# renderizador se los come: el articulo publicado dejaria de ser identico al del
# PDF. Escapar las entidades que HTML exige es lo minimo que preserva el texto
# literal, y no es "corregir" el original: es impedir que el renderizador lo
# altere (invariante de fidelidad normativa).
# =============================================================================

source(here::here("10_utils", "10_utils.R"))
instalar_si_falta(c("jsonlite", "fs", "here", "stringi", "yaml"))
source(here::here("10_utils", "10_configuracion.R"))
source(here::here("10_utils", "10_ley_chile.R"))
source(here::here("10_utils", "10_atribucion.R"))

ORIGEN <- "34_generar_paginas"

# ---- Utilidades de presentacion ---------------------------------------------
# nombre_corto(), formatear_numero() y ROL_GRUPO viven en 10_utils/10_utils.R:
# los comparte con 00_generar_borradores.R, que rotula las mismas normas.

# Diccionario slug -> nombre corto, para poder rotular un enlace a otra norma sin
# tener que cargar su JSON entero cada vez. Se rellena en la corrida.
NOMBRES <- new.env(parent = emptyenv())
nombre_de <- function(slug) {
  if (!is.null(NOMBRES[[slug]])) NOMBRES[[slug]] else slug
}
enlace_norma <- function(slug) {
  sprintf('<a href="%s.html">%s</a>', slug, escapar_html(nombre_de(slug)))
}

# YAML acepta JSON como subconjunto, asi que serializar con toJSON produce un
# escalar siempre valido: titulos con comillas, dos puntos o corchetes no rompen
# el front matter. Escribirlos a mano con paste0('"', x, '"') si lo rompe.
escalar_yaml <- function(x) as.character(jsonlite::toJSON(x, auto_unbox = TRUE))

# El titulo de la pestana del navegador. Se escribe completo porque el que arma Quarto
# une las partes con una raya, que la guia de estilo no admite.
titulo_pestana <- function(x)
  paste("pagetitle:", escalar_yaml(sprintf("%s (%s)", x, SITIO_TITULO)))

# Convierte el texto de un segmento en parrafos HTML, uno por bloque.
parrafos_html <- function(texto) {
  bloques <- strsplit(texto, "\n\n", fixed = TRUE)[[1]]
  bloques <- bloques[nzchar(trimws(bloques))]
  paste0("<p>", escapar_html(trimws(bloques)), "</p>", collapse = "\n")
}

# El nombre de un articulo como encabezado. Lo que va despues del numero («transitorio»,
# «de la Ley General de Educación») se ve y sale en los resultados, pero no pesa en la
# busqueda. Pagefind busca por comienzo de palabra, y con «transitorio» en decenas de
# encabezados la consulta «un alumno trans pide que lo llamen por su nombre social» dejaba
# de encontrar la Circular 812. Medido el 2027-01-01 (de 8 a 7 de 10).
# El «de la…» se quita solo en los articulos de otra norma: los titulos de un dictamen
# tambien lo traen, y ahi es lo que se busca.
encabezado_articulo <- function(a) {
  cola <- if (is.null(a$ajeno)) "(?i) (transitorio)$" else "(?i) (transitorio\\b.*|del? .*)$"
  sprintf("## %s {#%s .titulo-articulo}",
          sub(cola, ' [\\1]{data-pagefind-weight="0"}', a$etiqueta, perl = TRUE), a$id)
}

# ---- Como se nombra y se presenta una norma ----------------------------------
# El titulo para leer: en minusculas cuando el documento lo trae en mayusculas
# sostenidas (REEMPLAZOS_TITULO, 10_configuracion.R). El literal queda en la ficha.
en_mayusculas <- function(x) identical(x, toupper(x))
titulo_para_leer <- function(titulo) {
  x <- gsub("\\s+", " ", trimws(titulo))
  if (!en_mayusculas(x)) return(x)
  x <- tolower(x)
  for (k in seq_along(REEMPLAZOS_TITULO))
    x <- gsub(names(REEMPLAZOS_TITULO)[k], REEMPLAZOS_TITULO[[k]], x, perl = TRUE)
  # Mayuscula al comienzo, aunque antes venga un numero ("3. Expulsión"), y despues
  # de un punto seguido.
  gsub("(^[^[:alpha:]]*|[.] +)([[:alpha:]])", "\\1\\U\\2", x, perl = TRUE)
}

# Que se sabe de la vigencia y del texto, en palabras. Cuando la norma trae un aviso
# de vigencia, el aviso lo dice y aqui no se repite. «Vigente» va siempre con la fecha de
# la version: una ley cambia, y lo que rige es una version de ella. Salvo que Ley Chile
# traiga una fecha imposible (version_creible, 10_utils/10_ley_chile.R).
estado_en_palabras <- function(n) c(
  if (identical(n$vigencia$estado, "vigente") && version_creible(n))
    sprintf("%s, versión del %s", n$vigencia$rotulo, fecha_en_palabras(n[["version"]]))
  else if (!n$vigencia$estado %in% ESTADOS_CON_AVISO) n$vigencia$rotulo,
  if (identical(n$origen_texto, "ocr_pendiente_revision")) "Transcripción sin revisar"
)

# "Decreto con fuerza de ley 2, de 2009": lo que identifica a una norma que se nombra por
# su nombre y no por su numero. El anio es el de promulgacion, que es con el que se cita.
identidad <- function(n) {
  if (is.null(n[["nombre"]]) || is.null(n[["numero"]]) || is.null(n[["promulgada"]])) return(NULL)
  sprintf("%s %s, de %s", n$tipo_etiqueta, formatear_numero(n[["numero"]]),
          substr(n[["promulgada"]], 1L, 4L))
}

# "Ley, 2011. Vigencia sin confirmar." Es la insignia que pide la decision de
# funcionalidad del 2026-08-25: toda norma declara a la vista de que tipo de fuente
# viene, en cada lugar donde aparece. Va como texto y no sobre un color. En lo que
# orienta, ademas, quien lo publica: "Orientación, 2026. Ministerio de Educación".
texto_tipo <- function(n) {
  anio <- if (is.null(n[["anio"]])) "sin año determinado" else as.character(n[["anio"]])
  que_es <- if (is.null(identidad(n))) paste0(n$tipo_etiqueta, ", ", anio) else identidad(n)
  paste(c(que_es, n[["emisor"]], estado_en_palabras(n)), collapse = ". ")
}
linea_tipo <- function(n)
  sprintf('<p class="linea">%s</p>',
          sub(n$tipo_etiqueta, sprintf('<span class="insignia">%s</span>', n$tipo_etiqueta),
              escapar_html(texto_tipo(n)), fixed = TRUE))

# Lo que el buscador muestra de una norma ademas de su nombre viaja en el indice, en
# un elemento vacio por dato: el valor va en un atributo y asi no entra al texto en
# que se busca.
dato_buscador <- function(nombre, valor) sprintf(
  '<span data-pagefind-meta="%s[data-valor]" data-valor="%s"></span>', nombre,
  gsub('"', "&quot;", escapar_html(valor), fixed = TRUE))

# "34 normas" o, si hay de los dos, "34 normas y 4 documentos que orientan": lo que no es
# una norma no se cuenta como si lo fuera.
orienta <- function(n) n$tipo %in% TIPOS_QUE_ORIENTAN
contar_documentos <- function(ns) {
  n_orientan <- sum(vapply(ns, orienta, logical(1)))
  n_normas <- length(ns) - n_orientan
  paste(c(
    if (n_normas > 0L) paste(n_normas, if (n_normas == 1L) "norma" else "normas"),
    if (n_orientan > 0L) paste(n_orientan, if (n_orientan == 1L) "documento que orienta" else "documentos que orientan")
  ), collapse = " y ")
}

# Las normas que dejaron de regir van despues de las demas en cada listado.
dejo_de_regir <- function(n) n$vigencia$estado %in% c("sustituido", "sin_efecto")

# El aviso nombra a la norma que sustituye a esta, o a las que declara en `enlaza` (las
# dos cosas las comprueba 32), y aqui ese nombre se vuelve enlace. En el texto corto
# puede no estar, y entonces no hay nada que enlazar.
con_enlaces <- function(texto, destinos) {
  h <- escapar_html(texto)
  for (destino in unique(unlist(destinos))) {
    nombre <- escapar_html(nombre_del_acto(nombre_de(destino)))
    h <- sub(nombre, sprintf('<a href="%s.html">%s</a>', destino, nombre), h, fixed = TRUE)
  }
  h
}

enlaces_fuentes <- function(fuentes) vapply(fuentes, function(f) {
  if (is.null(f$url)) escapar_html(f$texto)
  else sprintf('<a href="%s">%s</a>', escapar_html(f$url), escapar_html(f$texto))
}, character(1))

# Aviso completo, arriba de la pagina de la norma: lo primero que se lee.
bloque_avisos <- function(n) {
  if (length(n$avisos) == 0L) return(character(0))
  c("```{=html}",
    vapply(n$avisos, function(a) {
      paste0('<div class="aviso" role="note">',
             sprintf("<p><strong>%s.</strong> %s</p>", escapar_html(a$rotulo),
                     con_enlaces(a$texto, c(n$vigencia$sustituido_por, a$enlaza))),
             sprintf('<p class="procedencia">%s %s</p>', escapar_html(a$antes_de_fuentes),
                     paste(enlaces_fuentes(a$fuentes), collapse = "; ")),
             "</div>")
    }, character(1)),
    "```",
    "")
}

# Aviso corto, en los listados.
avisos_cortos <- function(n) vapply(n$avisos, function(a)
  sprintf('<p class="norma-aviso"><strong>%s.</strong> %s</p>', escapar_html(a$rotulo),
          con_enlaces(a$corto, c(n$vigencia$sustituido_por, a$enlaza))), character(1))

# Una norma dentro de un listado: nombre, tipo, titulo y avisos. Es la misma en los
# indices, en las paginas de tema y, desde el navegador, en los resultados.
norma_en_listado <- function(n, ademas = NULL) c(
  '<div class="norma">',
  sprintf('<p class="norma-nombre">%s</p>', enlace_norma(n$slug)),
  linea_tipo(n),
  if (!is.null(n$titulo) && !identical(tolower(titulo_para_leer(n$titulo)), tolower(nombre_corto(n))))
    sprintf('<p class="norma-titulo">%s</p>', escapar_html(titulo_para_leer(n$titulo))),
  avisos_cortos(n),
  ademas,
  "</div>")

# ---- Bloque de relacionados --------------------------------------------------
# Va DESPUES del articulado y FUERA del contenedor indexado por Pagefind. Fuera a
# proposito: si las explicaciones entraran al indice, buscar "expulsion" empezaria
# a devolver paginas cuyo unico vinculo con la palabra es la frase "Comparten
# temas: medidas disciplinarias", y el buscador dejaria de responder sobre texto
# legal para responder sobre sus propios metadatos.
#
# Orden: sustitucion > mismo acto > modificacion > remision > tema. Es orden de fuerza juridica,
# no de similitud: que una norma haya sido sustituida cambia cual hay que
# aplicar; que otro archivo sea el mismo acto cambia que hay que leer para tener
# el acto completo; que comparta temas solo sugiere donde seguir leyendo.
TOPE_RELACIONES_TEMA <- 5L

RELACIONES <- NULL
# slug -> rotulo de las normas que dejaron de regir o quedaron anteriores a una ley.
ESTADO_CON_AVISO <- new.env(parent = emptyenv())

bloque_relacionados <- function(n) {
  propias <- Filter(function(r) identical(r$desde, n$slug), RELACIONES)
  if (length(propias) == 0L) return(character(0))

  por <- function(t) Filter(function(r) identical(r$tipo, t), propias)
  sus <- por("sustitucion")
  gru <- por("grupo_acto")
  mod <- por("modificacion")
  rem <- por("remision")
  tem <- por("tema")
  tem <- tem[order(-vapply(tem, function(r) r$n_temas, integer(1)),
                   vapply(tem, function(r) r$hacia, character(1)))]
  omitidas <- max(0L, length(tem) - TOPE_RELACIONES_TEMA)
  tem <- utils::head(tem, TOPE_RELACIONES_TEMA)

  # La nota solo la traen las remisiones colapsadas hacia un grupo de acto: el
  # enlace apunta a la resolucion pero representa al acto entero, y sin decirlo
  # se lee como si el cuerpo aprobado no estuviera incluido. La explicacion ya dice
  # que clase de vinculo es, asi que no lleva una etiqueta aparte.
  #
  # Una norma aparece una sola vez, con todos sus vinculos, y si dejo de regir o quedo
  # anterior a una ley, eso va primero: nadie deberia enterarse despues de abrirla.
  vinculos <- c(sus, gru, mod, rem, tem)
  hacia <- vapply(vinculos, function(r) r$hacia, character(1))
  item <- function(destino) sprintf(
    '<li><p class="norma-nombre">%s</p><p class="linea">%s</p></li>',
    enlace_norma(destino),
    escapar_html(paste(c(
      if (!is.null(ESTADO_CON_AVISO[[destino]])) paste0(ESTADO_CON_AVISO[[destino]], "."),
      vapply(vinculos[hacia == destino], function(r) paste0(r$explicacion,
        if (!is.null(r$nota)) paste0(" El enlace ", r$nota, ".") else ""), character(1))), collapse = " ")))

  c("",
    "## Normas relacionadas {#relacionadas}",
    "",
    "```{=html}",
    '<ul class="relacionadas">',
    vapply(unique(hacia), item, character(1)),
    "</ul>",
    # Los topes se declaran, no se aplican en silencio: si el lector no sabe que
    # la lista esta recortada, la lee como si fuera completa.
    if (omitidas > 0L)
      sprintf('<p class="procedencia">Se muestran las %d normas con más temas en común. Hay %d más con menos.</p>',
              TOPE_RELACIONES_TEMA, omitidas) else NULL,
    '<p class="procedencia">Estos vínculos los calcula un programa a partir de la vigencia declarada, las modificaciones que informa Ley Chile, las citas y los temas de cada norma. No son una lectura interpretativa.</p>',
    "```",
    "")
}

# ---- Bajo el nombre de un articulo --------------------------------------------
# slug de cada norma del sitio, por su identificador en Ley Chile. Se llena en la corrida.
SLUG_LEY_CHILE <- new.env(parent = emptyenv())

# "Ley 21.809, de 2026", con enlace a su pagina si esta en el sitio y, si no, a Ley Chile.
enlace_modificatoria <- function(m) {
  nombre <- sub(", de [0-9]{4}$", "", m$norma)
  slug <- if (is.null(m$id_ley_chile)) NULL else SLUG_LEY_CHILE[[as.character(m$id_ley_chile)]]
  destino <- if (!is.null(slug)) paste0(slug, ".html")
             else if (!is.null(m$id_ley_chile)) enlace_ley_chile(m$id_ley_chile)
  paste0(if (is.null(destino)) nombre else sprintf('<a href="%s">%s</a>', destino, nombre),
         sub("^.*(, de [0-9]{4})$", "\\1", m$norma))
}

# Fuera del indice de busqueda: si entrara, buscar "ley 21.809" devolveria cada articulo
# que esa ley toco y no la ley.
linea_modificacion <- function(a) {
  m <- ultima_modificacion(a)
  if (length(m) == 0L) return(NULL)
  sprintf('<p class="linea" data-pagefind-ignore>Última modificación: %s</p>',
          paste(vapply(m, enlace_modificatoria, character(1)), collapse = " y "))
}

# Un articulo que esta ley transcribe y que es de otra norma (10_utils/10_atribucion.R):
# quien lo trae, como se cita y, si despues cambio, donde esta el que rige.
VERBO_PRESENTE <- c(reemplaza = "Lo reemplaza", agrega = "Lo agrega", modifica = "Lo modifica")
VERBO_PASADO   <- c(reemplaza = "Lo reemplazó", agrega = "Lo agregó", modifica = "Lo modificó")
linea_ajeno <- function(a) {
  j <- a[["ajeno"]]
  if (is.null(j)) return(NULL)
  en_minuscula <- function(x) sin_grado(sub("^A", "a", x))
  cita <- escapar_html(sprintf("%s, %s", j$norma, en_minuscula(j$articulo)))
  enlace <- if (!is.null(j$id)) sprintf('<a href="%s.html#%s">%s</a>', j$slug, j$id, cita)
  quien <- paste("el", en_minuscula(j$lo_trae), "de esta ley")
  sprintf('<p class="linea" data-pagefind-ignore>%s</p>',
    if (is.null(enlace)) sprintf("%s %s. Se cita como %s, que no está en esta biblioteca.",
                                 VERBO_PRESENTE[[j$ordena]], quien, cita)
    else if (isTRUE(j$cambio_despues)) sprintf("%s %s y después cambió. El que rige es %s.",
                                               VERBO_PASADO[[j$ordena]], quien, enlace)
    else sprintf("%s %s. Se cita como %s.", VERBO_PRESENTE[[j$ordena]], quien, enlace))
}

# Un articulo que cambio otra norma: el texto es el del dia en que se dicto. Si la otra no
# esta en el sitio, no se sabe si rige: la Ley 18.962, por ejemplo, ya no. Si la curaduria
# ya avisa algo de ese articulo, el aviso lo dice con mas detalle y la linea sobra.
# De un codigo solo hay una seleccion, y lo que cambio puede no estar en ella.
es_seleccion <- function(slug)
  any(vapply(normas, function(n) identical(n$slug, slug) && identical(n$tipo, "codigo"), logical(1)))
linea_cambio <- function(a) {
  k <- a[["cambio_a"]]
  if (is.null(k) || !is.null(a[["aviso"]])) return(NULL)
  sprintf('<p class="linea" data-pagefind-ignore>Este artículo cambió otra norma. %s</p>',
          if (is.null(k$slug)) sprintf("Es %s %s, que no está aquí. Pudo cambiar o dejar de regir después.",
                                       if (startsWith(k$norma, "Ley")) "la" else "el", escapar_html(k$norma))
          else if (es_seleccion(k$slug)) sprintf("Es el %s, del que aquí hay solo una selección. Lo que rige hoy se lee en Ley Chile.", enlace_norma(k$slug))
          else sprintf("Lo que rige hoy se lee en ella: %s.", enlace_norma(k$slug)))
}

# Los parrafos de un articulo. Si es ajeno y la ley sigue con lo suyo antes del encabezado
# siguiente, una linea lo dice: sin ella, esas ordenes se leerian como parte del otro.
LINEA_SIGUE_LA_LEY <- "Hasta aquí el artículo transcrito. Lo que sigue es de esta ley."
cuerpo_articulo <- function(a) {
  if (is.null(a[["ajeno"]])) return(parrafos_html(a$texto))
  partes <- partes_ajeno(a$texto)
  c(parrafos_html(partes$transcrito),
    if (!is.null(partes$sigue)) c(sprintf('<p class="linea" data-pagefind-ignore>%s</p>', LINEA_SIGUE_LA_LEY),
                                  parrafos_html(partes$sigue)))
}

# Un articulo que en los establecimientos de los Servicios Locales rige con otro texto: la
# linea de arriba avisa que hay dos, y el segundo va completo debajo del general. Nunca se
# muestra uno solo sin decirlo: el Consejo Escolar de la Ley 19.979 es consultivo en el
# texto general y resolutivo en algunas materias en un Servicio Local.
linea_servicio_local <- function(a) {
  if (is.null(a$servicio_local)) return(NULL)
  sprintf('<p class="linea" data-pagefind-ignore>%s</p>', if (a$servicio_local$solo)
    "Solo rige en los establecimientos de los Servicios Locales. En el texto general no existe."
    else "Texto general. En los establecimientos de los Servicios Locales rige otro, que está más abajo.")
}

bloque_servicio_local <- function(a) {
  s <- a$servicio_local
  if (is.null(s)) return(NULL)
  c('<div class="aviso">',
    "<p><strong>Texto para los establecimientos de los Servicios Locales</strong></p>",
    parrafos_html(if (s$solo) a$texto else s$texto),
    sprintf('<p class="procedencia">Rige desde el traspaso a cada Servicio Local. En Costa Central fue el %s.%s Consta en: %s</p>',
            fecha_en_palabras(TRASPASO_COSTA_CENTRAL$fecha),
            if (is.null(s$incluye)) "" else sprintf(" Incluye un cambio posterior, de la %s.", escapar_html(s$incluye)),
            paste(enlaces_fuentes(c(s$fuentes, list(TRASPASO_COSTA_CENTRAL$fuente))), collapse = "; ")),
    "</div>")
}

# Lo que hay que saber antes de leer el articulo, porque su texto todavia no se exige o ya
# no rige. Lo declara la curaduria. Fuera del indice: no es texto de la norma.
aviso_articulo <- function(a) {
  v <- a[["aviso"]]
  if (is.null(v)) return(NULL)
  c('<div class="aviso" role="note" data-pagefind-ignore>',
    sprintf("<p><strong>%s.</strong> %s</p>", escapar_html(v$rotulo), con_enlaces(v$texto, v$enlaza)),
    sprintf('<p class="procedencia">Consta en: %s</p>', paste(enlaces_fuentes(v$fuentes), collapse = "; ")),
    "</div>")
}

# Donde se lee el documento oficial: el PDF que copia el sitio, o la direccion de quien lo
# publico cuando ese archivo no es el que hay que leer o no esta aqui.
pdf_de <- function(n) if (is.null(n[["enlace_oficial"]])) paste0("pdf/", n[["pdf"]]) else n[["enlace_oficial"]]

# ---- Pagina de una norma ----------------------------------------------------
pagina_norma <- function(n) {
  corto <- nombre_corto(n)
  titulo <- if (is.null(n$titulo)) NULL else titulo_para_leer(n$titulo)
  es_ocr <- n$origen_texto %in% c("ocr_pendiente_revision", "ocr_revisado")
  ocr_sin_revisar <- identical(n$origen_texto, "ocr_pendiente_revision")

  # Filtros de Pagefind. Salen del mismo dato que alimenta los indices
  # navegables, no de una lista paralela.
  #
  # UN ELEMENTO POR FILTRO, y no todos en un atributo separados por coma: medido
  # el 2026-08-25, Pagefind lee el atributo entero como el VALOR del primer
  # nombre de filtro, asi que la faceta "tipo" acababa teniendo veinte valores
  # del tipo "Ley, anio:2011, fuente:normativa, tema:..." y las facetas anio,
  # fuente y tema no existian.
  #
  # Los span van vacios a proposito: el valor viaja en el atributo, de modo que
  # el nombre de la faceta no entra al corpus de busqueda. Con texto visible,
  # buscar "normativa" devolveria las 24 normas.
  filtros <- c(
    paste0("tipo:", n$tipo_etiqueta),
    paste0("anio:", if (is.null(n$anio)) "sin año determinado" else as.character(n$anio)),
    paste0("fuente:", n$tipo_fuente),
    paste0("texto:", if (ocr_sin_revisar) "OCR sin revisar" else if (!is.null(n[["solo_ficha"]])) "solo la ficha" else "verificado"),
    paste0("vigencia:", n$vigencia$rotulo),
    paste0("rige:", if (dejo_de_regir(n)) "no" else "si")
  )
  if (length(n$tema) > 0L) filtros <- c(filtros, paste0("tema:", n$tema))
  spans_filtro <- c(
    "```{=html}",
    sprintf('<span data-pagefind-filter="%s"></span>', escapar_html(filtros)),
    dato_buscador("linea", texto_tipo(n)),
    if (length(n$avisos) > 0L) dato_buscador("avisos", as.character(jsonlite::toJSON(
      lapply(n$avisos, function(a) c(a$rotulo, a$corto))))),
    "```",
    ""
  )

  cab <- c(
    "---",
    paste("title:", escalar_yaml(corto)),
    titulo_pestana(if (identical(tolower(corto), tolower(titulo))) corto
                   else paste(c(corto, titulo), collapse = ": ")),
    "toc: true",
    paste("toc-title:", escalar_yaml(if (es_ocr) "Páginas" else if (n$n_articulos > 0L) "Articulado" else "Contenido")),
    "---",
    ""
  )

  # Encabezado: que es, como se llama y donde esta el documento oficial. El enlace va
  # siempre a la vista, no dentro de la ficha.
  encabezado <- c(
    "```{=html}",
    linea_tipo(n),
    # El titulo del Código Penal es su nombre: no se escribe dos veces.
    if (!identical(tolower(titulo), tolower(corto))) sprintf('<p class="norma-titulo">%s</p>',
      if (is.null(titulo)) "Título pendiente de revisión" else escapar_html(titulo)),
    sprintf('<p class="documento"><a href="%s">Ver el documento oficial (PDF)</a></p>', escapar_html(pdf_de(n))),
    "```",
    "")

  # Los avisos van antes que la ficha y que el texto: si un documento dejo de regir o
  # no es la norma completa, esa es la primera cosa que necesita saber quien lo
  # consulta, y saberla despues de haber leido el articulado es tarde.
  avisos <- bloque_avisos(n)

  # Aviso de texto reconocido. La condicion que fijo el equipo el 2026-08-25 es que
  # el texto reconocido no se publica como cita textual hasta que una persona lo
  # revise: aqui lo dice completo y cada pagina lo repite en una linea.
  #
  # Va DENTRO del cuerpo que indexa Pagefind, donde siempre estuvo. Medido el
  # 2027-01-01: al sacarlo, la palabra «transcripción» deja de contar como «trans...»,
  # cambian los puntajes de las diez consultas de evaluacion y la del nombre social de
  # un alumno trans deja de encontrar la Circular 812 (de 8 a 7 de 10).
  aviso_ocr <- if (!es_ocr) character(0) else c(
    "```{=html}",
    '<div class="aviso" role="note">',
    if (ocr_sin_revisar) c(
      sprintf("<p><strong>Transcripción sin revisar.</strong> %s.</p>", escapar_html(AVISO_OCR_PENDIENTE)),
      "<p>No es una cita textual y puede tener errores de lectura. Sirve para encontrar el documento y ubicarse en él. Para citar, use el PDF.</p>"
    ) else
      "<p><strong>Transcripción revisada</strong> por el equipo de convivencia. La fuente oficial sigue siendo el PDF.</p>",
    "</div>",
    "```",
    "")

  # Ficha del documento: lo que alguien revisa una vez, plegado para que no se
  # interponga entre la persona y el texto.
  #
  # El anio curado viaja con su procedencia a la vista. Un metadato aportado por
  # una persona sin decir de donde salio es indistinguible de uno inventado.
  #
  # Acceso con [[ ]] y no con $: desde que la norma publica
  # `fuente_anios_alternativos`, `fuente_anio` es prefijo de otra clave del mismo
  # objeto, y `anio` lo es de `anios_alternativos`. Hoy el escritor emite las dos
  # claves siempre, asi que $ acertaria; el acceso exacto no depende de eso.
  fila <- function(termino, valor, procedencia = NULL) c(
    sprintf("<dt>%s</dt>", termino),
    paste0("<dd>", valor,
           if (!is.null(procedencia))
             sprintf(' <span class="procedencia">De dónde sale: %s</span>', escapar_html(con_mayuscula(procedencia))),
           "</dd>"))
  ficha <- c(
    "```{=html}",
    # En una transcripcion la ficha queda dentro del cuerpo indexado, y es
    # procedencia, no contenido: se le dice a Pagefind que no la lea.
    '<details class="ficha-norma" data-pagefind-ignore>',
    "<summary>Ficha del documento</summary>",
    "<dl>",
    if (!is.null(n$titulo) && !identical(titulo, n$titulo)) fila("Título oficial", escapar_html(n$titulo)),
    fila("Tipo de fuente", if (orienta(n)) sprintf("%s, no es una norma", n$tipo_etiqueta)
         else sprintf("Normativa: %s", escapar_html(n$tipo_etiqueta)), n[["fuente_tipo"]]),
    if (!is.null(n[["emisor"]])) fila("Quién lo publica", escapar_html(n[["emisor"]]), n[["fuente_emisor"]]),
    if (!is.null(n[["nombre"]])) fila("Nombre", escapar_html(n[["nombre"]]), n[["fuente_nombre"]]),
    fila("Año de publicación",
         if (is.null(n[["anio"]])) "Sin dato. No se pudo leer en el documento." else n[["anio"]],
         n[["fuente_anio"]]),
    if (!is.null(n$vigencia[["fuente"]]))
      fila("Vigencia", escapar_html(n$vigencia$rotulo), n$vigencia[["fuente"]]),
    if (!is.null(n[["id_ley_chile"]]))
      fila("Versión", sprintf('%s. <a href="%s">Ver en Ley Chile</a>', fecha_en_palabras(n[["version"]]),
                              enlace_ley_chile(n[["id_ley_chile"]]))),
    # Solo aparece cuando la curaduria declaro alguno: explica por que una cita "de
    # 1996" a un documento que el catalogo ubica en 1997 lleva hasta aqui.
    if (length(n[["anios_alternativos"]]) > 0L)
      fila("También se cita con el año", paste(unlist(n[["anios_alternativos"]]), collapse = ", "),
           n[["fuente_anios_alternativos"]]),
    fila("Extensión", paste0(
      n$paginas, if (n$paginas == 1L) " página" else " páginas",
      if (n$n_articulos > 0L) sprintf(" y %d %s", n$n_articulos, if (n$n_articulos == 1L) "artículo" else "artículos"))),
    fila("Temas", if (length(n$tema) == 0L) "Sin tema asignado" else
      paste(sprintf('<a href="%s.html">%s</a>', slug_tema(unlist(n$tema)),
                    escapar_html(con_mayuscula(unlist(n$tema)))), collapse = ", ")),
    if (length(n$notas_ficha) > 0L) c("<dt>Notas</dt>", paste0("<dd>", escapar_html(unlist(n$notas_ficha)), "</dd>")),
    "</dl>",
    "</details>",
    "```",
    ""
  )

  # Contenedor indexable de Pagefind, emitido como HTML CRUDO y no como Div
  # cercado (`:::`). El cambio no es de estilo: es lo que pone los articulos en el
  # indice lateral. Pandoc arma el indice recorriendo los Div de SECCION del nivel
  # superior del documento; un encabezado anidado dentro de un Div ordinario -que
  # es lo que produce `:::`- no genera entrada. Por eso las 25 paginas de norma
  # tenian una sola linea en su indice, "Normas relacionadas", que es el unico
  # encabezado que se emite FUERA del contenedor.
  #
  # Un bloque de HTML crudo, en cambio, no anida el arbol sintactico: las etiquetas
  # de apertura y cierre son bloques HERMANOS de los encabezados, asi que los
  # encabezados quedan en el nivel superior (entran al indice) y en el HTML de
  # salida siguen encerrados entre las dos etiquetas (siguen dentro del cuerpo que
  # Pagefind indexa). Medido con Quarto 1.9.38 antes de escribir esto: variante con
  # `:::`, 1 entrada; variante con HTML crudo, una entrada por articulo, con el
  # <div> abriendo antes del primer <h2> y cerrando despues del ultimo.
  #
  # Los `id` NO se tocan: los sigue escribiendo slugificar() en el `{#id}` de cada
  # encabezado. Ese es el invariante que protege las citas ya copiadas fuera del
  # sitio.
  #
  # escapar_html() sobre el valor del atributo: con `:::` lo escapaba Quarto al
  # escribir el HTML; al emitir la etiqueta a mano hay que hacerlo aqui. Hoy ningun
  # nombre corto trae & < > (medido: 0 de 25), asi que la salida es identica; la
  # llamada existe para que siga siendolo si manana uno los trae.
  abre <- c(
    "```{=html}",
    sprintf('<div data-pagefind-body="true" data-pagefind-meta="norma:%s">',
            escapar_html(gsub('"', "", corto))),
    "```"
  )
  cierra <- c("```{=html}", "</div>", "```")

  # --- Documento sin texto de ninguna clase ---
  if (identical(n$origen_texto, "sin_texto")) {
    cuerpo <- c(
      "```{=html}",
      '<div class="aviso" role="note">',
      "<p><strong>Sin texto.</strong> Este documento todavía no tiene una transcripción. ",
      "Está completo en el documento oficial.</p>",
      "</div>",
      "```",
      ""
    )
    return(paste(c(cab, encabezado, avisos, ficha, abre, "", spans_filtro, cuerpo, cierra,
                   bloque_relacionados(n), ""),
                 collapse = "\n"))
  }

  # --- Transcripcion automatica ---
  if (es_ocr) {
    # Los saltos de linea se conservan tal cual (pre-wrap en la hoja de estilo).
    # No se refluye: a un texto sin revisar no se le adivina ademas la estructura
    # de parrafos, y revisarlo es mucho mas facil si lo que se ve en el sitio es
    # exactamente lo que hay en el archivo que se corrige.
    secciones <- unlist(lapply(n$articulos, function(a) {
      c(sprintf("## %s {#%s .titulo-articulo}", a$etiqueta, a$id),
        "",
        "```{=html}",
        if (ocr_sin_revisar) '<p class="linea" data-pagefind-ignore>Transcripción sin revisar</p>',
        aviso_articulo(a),
        sprintf('<div class="transcripcion" id="cuerpo-%s">', a$id),
        paste0("<pre>", escapar_html(a$texto), "</pre>"),
        "</div>",
        "```",
        "")
    }))

    return(paste(c(cab, encabezado, avisos, abre, "", spans_filtro, aviso_ocr, ficha,
                   secciones, cierra, bloque_relacionados(n), ""),
                 collapse = "\n"))
  }

  # --- Articulado verificado ---
  # Contenedor indexable. Pagefind toma como registro el contenido marcado con
  # data-pagefind-body y genera un sub-resultado por cada encabezado con id que
  # encuentre dentro: por eso cada articulo lleva su "## etiqueta {#id}" y por eso
  # el ancla del HTML es exactamente el id que escribio el segmentador.
  secciones <- unlist(lapply(n$articulos, function(a) {
    c(encabezado_articulo(a),
      "",
      "```{=html}",
      if (!is.null(n[["solo_ficha"]])) sprintf('<p class="linea" data-pagefind-ignore>%s</p>', escapar_html(n[["solo_ficha"]])),
      # Un PDF digital puede traer paginas escaneadas, como las firmadas.
      if (isTRUE(a$transcrita)) '<p class="linea" data-pagefind-ignore>Transcripción sin revisar</p>',
      linea_ajeno(a),
      linea_servicio_local(a),
      linea_modificacion(a),
      linea_cambio(a),
      sprintf('<div class="articulo" id="cuerpo-%s">', a$id),
      aviso_articulo(a),
      if (!isTRUE(a$servicio_local$solo)) cuerpo_articulo(a),
      bloque_servicio_local(a),
      "</div>",
      "```",
      "")
  }))

  paste(c(cab, encabezado, avisos, ficha, abre, "", spans_filtro, secciones, cierra,
          bloque_relacionados(n), ""),
        collapse = "\n")
}

# ---- Piezas interpretativas --------------------------------------------------
# Fichas, preguntas frecuentes y glosario son INTERPRETACION institucional, no
# cita textual. El invariante del proyecto es que no se publican sin firma: el
# sitio muestra una pieza solo si declara `estado: validada` Y trae
# `validado_por` con un nombre. Las dos condiciones, no una.
#
# Y la compuerta ABORTA, no filtra en silencio: una pieza marcada como validada
# sin firma es un error de curaduria que alguien tiene que ver, no un archivo que
# convenga saltarse calladamente.
#
# El front matter lo escribe A MANO el equipo de convivencia, asi que la compuerta
# se defiende de lo que una PERSONA escribe, no de lo que un script emite. Tres
# familias medidas en el encargo v4 y cerradas aqui (v5):
#   - `as.character()` convierte en texto el booleano de YAML: quien escribiera
#     `validado_por: no` (que en YAML 1.1 es el booleano falso) firmaba la pieza
#     como «FALSE» y el sitio lo imprimia. Igual con `true`, `0`, `.nan` y una
#     fecha suelta. Por eso ahora se valida el TIPO del valor y no solo que no
#     este vacio.
#   - `validado_por: []` hacia que la comprobacion valiera NA, y `Filter` descarta
#     los NA de los DOS lados: la pieza ni abortaba ni se publicaba. Desaparecia,
#     que es exactamente lo que CLAUDE.md 11.5 prohibe.
#   - un front matter que declarara `archivo:` o `cuerpo:` dejaba el objeto con
#     nombres duplicados, y `[[ ]]` devuelve el primero, que es el del YAML: el
#     texto publicado dejaba de ser el cuerpo revisado. No pasa por `$`, asi que
#     el acceso exacto no lo cerraba.
# Todo aborto nombra el archivo y el campo: quien lee el error es una persona del
# equipo de convivencia, no un programador.

# Un escalar de texto, y nada mas. Es la comprobacion que faltaba: `as.character()`
# sobre un booleano, un numero o una fecha de YAML tambien produce texto, y ahi es
# por donde se colaban las firmas que no eran nombres.
escalar_texto <- function(x) is.character(x) && length(x) == 1L && !is.na(x)

# Espacios que una persona pega sin verlos: el duro (U+00A0) que insertan Word y
# el navegador, los de ancho fijo, el de ancho cero y la marca de orden de bytes.
# `trimws()` no toca ninguno, y por eso `estado: "validada<U+00A0>"` abortaba con
# un mensaje que decia que `validada` no vale y que `validada` si.
# Se construyen por PUNTO DE CODIGO y no como literales: un espacio duro escrito
# dentro de este mismo archivo fuente seria exactamente igual de invisible aqui
# que en el front matter que intenta cazar, y nadie podria revisar esta linea.
ESPACIOS_INVISIBLES <- paste0("[", intToUtf8(c(0x00a0, 0x1680, 0x2000:0x200b,
                                               0x202f, 0x205f, 0x3000, 0xfeff)), "]")
normalizar_espacios <- function(x)
  trimws(gsub("\\s+", " ", gsub(ESPACIOS_INVISIBLES, " ", x)))
# Para los campos de dominio cerrado (`tipo`, `estado`): aceptar lo bien
# intencionado, abortar lo desconocido.
normalizar_clave <- function(x) tolower(normalizar_espacios(x))

# Campos que pone el generador y que el front matter no puede declarar.
CLAVES_RESERVADAS <- c("archivo", "cuerpo")
ESTADOS_PIEZA <- c("borrador", "validada")

# Lo que una persona escribe cuando todavia no ha validado nada. Ninguno es un
# nombre, y todos pasarian la regla de "dos palabras" o la de "tiene una letra".
# Una lista por enumeracion NO cierra la familia (`sin asignar`, `no aplica` y
# `por confirmar` siguen pasando): es un colador de lo mas frecuente, no una
# garantia, y asi esta declarado en el log.
NO_SON_FIRMA <- c("null", "na", "n/a", "s/i", "si", "no", "pendiente",
                  "por definir", "x", "xx", "tbd")

leer_pieza <- function(ruta) {
  rel <- fs::path_rel(ruta, here::here())
  aviso_codificacion <- function() {
    stop(sprintf(paste0("La pieza %s no está guardada en UTF-8.\n",
                        "  Vuelve a guardarla con codificación UTF-8 desde tu editor. ",
                        "Suele pasar al escribir\n  un nombre con tilde en un editor de Windows, ",
                        "o al elegir «Unicode» en vez de «UTF-8»."), rel), call. = FALSE)
  }
  # La validez UTF-8 se comprueba ANTES de tocar el texto: un archivo en Latin-1
  # hacia reventar `trimws()` con `input string N is invalid UTF-8` sin decir de
  # que archivo hablaba. El tryCatch cubre ademas UTF-16, donde `rawToChar()`
  # revienta antes por los bytes nulos y vuelca la cadena cruda a la consola.
  ok_utf8 <- tryCatch(validUTF8(rawToChar(readBin(ruta, "raw", file.size(ruta)))),
                      error = function(e) FALSE, warning = function(w) FALSE)
  if (!isTRUE(ok_utf8)) aviso_codificacion()

  lineas <- readLines(ruta, warn = FALSE)
  cortes <- which(trimws(lineas) == "---")
  if (length(cortes) < 2L) {
    stop(sprintf(paste0("La pieza %s no tiene front matter delimitado por '---'.\n",
                        "  El archivo tiene que empezar con una línea '---', los campos ",
                        "(`tipo`, `estado`, `titulo`...)\n  y otra línea '---'."), rel),
         call. = FALSE)
  }
  # El lector de YAML avisa en ingles y sin decir de que archivo habla. El error
  # mas probable al editar a mano es dejar un campo escrito dos veces
  # («Duplicate map key»), y sin el nombre del archivo hay 22 donde buscar.
  fm <- tryCatch(
    yaml::yaml.load(paste(lineas[(cortes[1] + 1L):(cortes[2] - 1L)], collapse = "\n")),
    error = function(e) {
      stop(sprintf(paste0("No se pudo leer el front matter de %s.\n",
                          "  El lector de YAML dice: %s\n",
                          "  Suele ser un campo escrito dos veces, una comilla sin cerrar o una ",
                          "tabulación.\n  Si el lector da un número de línea, cuenta desde el ",
                          "primer '---', no desde el\n  principio del archivo."),
                  rel, conditionMessage(e)), call. = FALSE)
    })
  if (!is.list(fm) || is.null(names(fm)) || any(!nzchar(names(fm)))) {
    stop(sprintf(paste0("El front matter de %s no es una lista de `campo: valor`.\n",
                        "  Cada línea entre los '---' del principio tiene que tener la ",
                        "forma `campo: valor`."), rel), call. = FALSE)
  }
  invadidas <- intersect(names(fm), CLAVES_RESERVADAS)
  if (length(invadidas) > 0L) {
    stop(sprintf(paste0("El front matter de %s declara %s.\n",
                        "  Esos campos los pone el generador. Declararlos en el front matter ",
                        "reemplaza el texto\n  revisado de la pieza por el del YAML, sin aviso. ",
                        "Borra esa línea del front matter."),
                 rel, paste0("`", invadidas, "`", collapse = " y ")), call. = FALSE)
  }
  cuerpo <- if (cortes[2] < length(lineas)) lineas[(cortes[2] + 1L):length(lineas)] else character(0)
  c(fm, list(archivo = ruta, cuerpo = cuerpo))
}

TIPOS_PIEZA <- c(ficha = "Fichas por norma", faq = "Preguntas frecuentes",
                 glosario = "Glosario")

# ---- Reglas de campo ---------------------------------------------------------
# El destinatario de todo lo que sigue es una persona del equipo de convivencia.
# Cada regla devuelve el reparo en su idioma, con un ejemplo VALIDO cuando hace
# falta: un mensaje que ilustra con un valor que publicaria mal es un mensaje que
# ensena a romper la compuerta.

# Un nombre de persona: al menos dos palabras alfabeticas de dos letras o mas.
# Una sola palabra no distingue "Perez" de "pendiente". Limite conocido y
# declarado: rechaza `J. Perez` (inicial y apellido) y los nombres cuyos tokens
# tienen una sola letra, como muchos nombres chinos.
es_nombre_de_persona <- function(x) {
  if (!escalar_texto(x)) return(FALSE)
  v <- normalizar_espacios(x)
  if (!nzchar(v) || normalizar_clave(v) %in% NO_SON_FIRMA) return(FALSE)
  palabras <- strsplit(v, "[^[:alpha:]]+")[[1]]
  sum(nchar(palabras) >= 2L) >= 2L
}

# Fecha ISO real, no una cadena con forma de fecha: `2026-13-45` tiene el formato
# y no existe.
es_fecha_plausible <- function(x) {
  if (!escalar_texto(x)) return(FALSE)
  v <- normalizar_espacios(x)
  grepl("^[0-9]{4}-[0-9]{2}-[0-9]{2}$", v) &&
    !is.na(suppressWarnings(as.Date(v, format = "%Y-%m-%d")))
}

MESES <- c("enero", "febrero", "marzo", "abril", "mayo", "junio", "julio", "agosto",
           "septiembre", "octubre", "noviembre", "diciembre")
fecha_en_palabras <- function(x) {
  f <- as.POSIXlt(as.Date(normalizar_espacios(as.character(x)), format = "%Y-%m-%d"))
  sprintf("%d de %s de %d", f$mday, MESES[f$mon + 1L], f$year + 1900L)
}

# Las anclas que el sitio puede resolver de verdad: los `id` que 32 escribio en
# los JSON de norma. Se construye desde los datos, nunca desde una lista aparte
# que haya que acordarse de mantener.
anclas_disponibles <- function(normas) {
  z <- lapply(normas, function(n) vapply(n[["articulos"]], function(a) a[["id"]], character(1)))
  names(z) <- vapply(normas, function(n) n[["slug"]], character(1))
  z
}

# El ancla se valida con la forma EXACTA que se publica, no con una aproximacion.
# `sub("[.]html", "", ancla)` aceptaba `norma#art-1` (sin extension),
# `norma.html#a#b` (fragmento partido) y `norma#art-1.html`: las tres se emiten
# TAL CUAL al HTML, donde son 404. Una compuerta que valida una cadena distinta de
# la que publica no valida nada.
#
# Se cruza ademas contra `norma` y `articulo`, que son el TEXTO del enlace: sin
# ese cruce, `{norma: dto_215, articulo: art-1, ancla: "ley_20536.html#art-16-d"}`
# publica una cita que NOMBRA una norma y LLEVA a otra, que es lo contrario de la
# fidelidad que el sitio promete. Medido antes de exigirlo: las 92 entradas de
# `fuentes` del corpus real ya cumplen las tres condiciones.
ancla_resuelve <- function(fuente, disponibles) {
  if (!is.list(fuente)) return(FALSE)
  a <- fuente[["ancla"]]
  if (!escalar_texto(a)) return(FALSE)
  a <- normalizar_espacios(a)
  m <- regmatches(a, regexec("^([^#/]+)[.]html#([^#]+)$", a))[[1]]
  if (length(m) != 3L) return(FALSE)
  ids <- disponibles[[m[2]]]
  if (is.null(ids) || !m[3] %in% ids) return(FALSE)
  identical(m[2], normalizar_espacios(fuente[["norma"]])) &&
    identical(m[3], normalizar_espacios(fuente[["articulo"]]))
}

# Entradas de `fuentes` en forma segura. Sobre un BORRADOR no se exige la forma de
# `fuentes` (a medio llenar es su estado normal), asi que no se puede dar por
# hecho que cada entrada sea una lista: `f[["ancla"]]` sobre un vector atomico
# revienta con `subindice fuera de los limites`, y era el estado de trabajo diario
# del equipo el que paraba el pipeline con un error de R sin nombre de archivo.
fuentes_en_forma <- function(p) {
  fu <- p[["fuentes"]]
  if (!is.list(fu)) return(list())
  Filter(is.list, fu)
}
# Un ancla ilegible se rotula, no se imprime vacia: `- ``` no le dice nada a nadie.
rotulo_ancla <- function(f) {
  a <- f[["ancla"]]
  if (!escalar_texto(a)) return("(el campo `ancla` no es texto)")
  if (!nzchar(trimws(a))) return("(el campo `ancla` está vacío)")
  a
}

# Revisa UNA pieza y DEVUELVE los reparos en vez de abortar, para poder juntarlos
# todos: una sola corrida tiene que decir todo lo que hay que arreglar, no el
# primer problema y a empezar de nuevo.
revisar_pieza <- function(p) {
  r <- character(0)

  tipo <- p[["tipo"]]
  if (is.null(tipo)) {
    r <- c(r, "falta el campo `tipo`. Tiene que ser uno de: ficha, faq, glosario.")
  } else if (!escalar_texto(tipo)) {
    r <- c(r, "el campo `tipo` no es una palabra suelta. Escríbelo así: `tipo: ficha`.")
  } else if (!normalizar_clave(tipo) %in% names(TIPOS_PIEZA)) {
    r <- c(r, sprintf("el campo `tipo` dice `%s`, que no existe. Usa ficha, faq o glosario.",
                      normalizar_espacios(tipo)))
  }

  estado <- p[["estado"]]
  validada <- FALSE
  if (is.null(estado)) {
    r <- c(r, "falta el campo `estado`. Tiene que decir `borrador` o `validada`.")
  } else if (!escalar_texto(estado)) {
    r <- c(r, "el campo `estado` no es una palabra suelta. Escríbelo así: `estado: borrador`.")
  } else if (!normalizar_clave(estado) %in% ESTADOS_PIEZA) {
    r <- c(r, sprintf("el campo `estado` dice `%s`. Solo valen `borrador` y `validada`.",
                      normalizar_espacios(estado)))
  } else {
    validada <- identical(normalizar_clave(estado), "validada")
  }

  # `titulo` lo lee el índice de piezas, no solo la página: sin él el pipeline
  # moría lejos del archivo que lo causaba, con un error de longitud de R.
  titulo <- p[["titulo"]]
  if (is.null(titulo)) {
    r <- c(r, "falta el campo `titulo`. Es el nombre con que la pieza aparece en el índice.")
  } else if (!escalar_texto(titulo)) {
    r <- c(r, paste0("el campo `titulo` no es texto. Si escribiste `no` o `si` sin comillas, ",
                     "YAML los lee como verdadero/falso. Ponlo entre comillas: ",
                     "`titulo: \"¿Qué exige la ley para expulsar?\"`."))
  } else if (!nzchar(normalizar_espacios(titulo))) {
    r <- c(r, "el campo `titulo` está vacío. Escribe el nombre con que la pieza aparecerá en el índice.")
  }

  v <- p[["validado_por"]]
  if (!is.null(v)) {
    if (!escalar_texto(v)) {
      r <- c(r, paste0("el campo `validado_por` no trae UN nombre escrito como texto. Una lista ",
                       "de nombres no vale, y si\n      pusiste `no`, `off`, `N` o `false`, YAML ",
                       "los lee como el valor falso. Déjalo en `null` mientras\n      la pieza sea ",
                       "un borrador, o escribe una sola firma: `validado_por: \"María Pérez\"`."))
    } else if (!es_nombre_de_persona(v)) {
      r <- c(r, sprintf(paste0("el campo `validado_por` dice `%s`, que no es el nombre de una ",
                               "persona. Tiene que traer\n      nombre y apellido. Déjalo en `null` ",
                               "mientras la pieza sea un borrador, o firma así:\n      ",
                               "`validado_por: \"María Pérez\"`."), normalizar_espacios(v)))
    }
  }

  # Lo que sigue solo se le exige a una pieza que dice estar validada: un borrador
  # a medio llenar es lo normal, y abortar por eso pararia el pipeline cada dia.
  if (validada) {
    # Solo si el campo NO esta: si esta y es invalido, el reparo de arriba ya lo
    # dijo, y anadir "no trae validado_por" sobre un campo que si esta escrito es
    # mandar a la persona a buscar algo que tiene delante.
    if (is.null(v)) {
      r <- c(r, paste0("dice `estado: validada` pero no trae `validado_por`. Una pieza ",
                       "interpretativa sin firma no se\n      publica: completa `validado_por` y ",
                       "`fecha_validacion`, o vuelve a `estado: borrador`."))
    }
    f <- p[["fecha_validacion"]]
    if (is.null(f)) {
      r <- c(r, "dice `estado: validada` pero no trae `fecha_validacion`. Escríbela así: `fecha_validacion: \"2026-09-01\"`.")
    } else if (!es_fecha_plausible(f)) {
      r <- c(r, sprintf(paste0("el campo `fecha_validacion` dice `%s`, que no es una fecha. ",
                               "Escríbela como año-mes-día\n      entre comillas: ",
                               "`fecha_validacion: \"2026-09-01\"`."),
                        paste(as.character(f), collapse = ", ")))
    }
    fu <- p[["fuentes"]]
    if (is.null(fu)) {
      r <- c(r, paste0("dice `estado: validada` pero no trae `fuentes`. Cada afirmación de una ",
                       "pieza tiene que\n      poder anclarse a un artículo; una pieza sin ",
                       "fuentes es una opinión, no una lectura de la normativa."))
    } else if (!is.list(fu) || length(fu) == 0L) {
      r <- c(r, paste0("el campo `fuentes` no es una lista de entradas. Se escribe una por línea, ",
                       "empezando por `-`:\n      `fuentes:`\n      `  - {norma: ",
                       "ley_20536_violencia_escolar, articulo: art-16-d, ancla: ",
                       "\"ley_20536_violencia_escolar.html#art-16-d\"}`."))
    } else {
      for (i in seq_along(fu)) {
        e <- fu[[i]]
        if (!is.list(e)) {
          r <- c(r, sprintf(paste0("en `fuentes`, la entrada %d no es un `{norma: ..., articulo: ",
                                   "..., ancla: \"...\"}`."), i))
          next
        }
        faltan <- Filter(function(k) !escalar_texto(e[[k]]) || !nzchar(normalizar_espacios(e[[k]])),
                         c("norma", "articulo", "ancla"))
        if (length(faltan) > 0L) {
          r <- c(r, sprintf("en `fuentes`, a la entrada %d le falta %s (o está en blanco).",
                            i, paste0("`", unlist(faltan), "`", collapse = " y ")))
        }
      }
    }
  }
  r
}

# `tipo` y `estado` se normalizan DESPUES de revisarlos, y el valor normalizado es
# el que usa todo lo de abajo. Las anclas se normalizan aqui tambien, y no solo al
# validarlas: se copian y pegan del navegador y llegan con espacios que nadie ve,
# y si se normalizaran solo en la comprobacion, un ancla con un espacio final
# pasaria la compuerta y se publicaria rota. Lo que se valida tiene que ser
# exactamente lo que se publica.
normalizar_pieza <- function(p) {
  p[["estado"]] <- normalizar_clave(p[["estado"]])
  p[["tipo"]]   <- normalizar_clave(p[["tipo"]])
  if (is.list(p[["fuentes"]])) {
    p[["fuentes"]] <- lapply(p[["fuentes"]], function(f) {
      if (!is.list(f)) return(f)
      for (k in c("norma", "articulo", "ancla"))
        if (escalar_texto(f[[k]])) f[[k]] <- normalizar_espacios(f[[k]])
      f
    })
  }
  p
}

# isTRUE() ademas de la comprobacion de tipo: sin el, un `validado_por: []` hacia
# que esto valiera NA y la pieza se caia de las dos listas a la vez.
firmada <- function(p) isTRUE(es_nombre_de_persona(p[["validado_por"]]))

slug_pieza <- function(p) paste0("pieza-", slugificar(tools::file_path_sans_ext(basename(p[["archivo"]]))))

cargar_piezas <- function(anclas) {
  # force() explicito: sin el, `anclas` es perezoso y solo se evalua dentro de
  # ancla_resuelve(), que solo se alcanza si alguna pieza llega validada y bien
  # formada. Un llamador que olvidara el argumento no fallaria hoy (0 piezas
  # validadas) y fallaria el dia de la primera firma, que es justo cuando nadie
  # quiere descubrirlo. El argumento obligatorio solo garantiza algo si se fuerza.
  force(anclas)
  raiz <- ruta_insumos("curaduria", "piezas")
  if (!fs::dir_exists(raiz)) return(list())
  archivos <- fs::dir_ls(raiz, glob = "*.md", recurse = TRUE)
  # Insensible a mayusculas: en Linux `Readme.md` y `LEEME.md` no son el mismo
  # archivo que `README.md`, y se parseaban como si fueran una pieza.
  archivos <- archivos[!tolower(basename(archivos)) %in% c("readme.md", "leeme.md")]
  if (length(archivos) == 0L) return(list())

  piezas <- lapply(archivos, leer_pieza)
  rel <- function(p) fs::path_rel(p[["archivo"]], here::here())

  reparos <- unlist(lapply(piezas, function(p) {
    r <- revisar_pieza(p)
    if (length(r) == 0L) return(NULL)
    paste0("  ", rel(p), "\n", paste0("    - ", r, collapse = "\n"))
  }))
  if (length(reparos) > 0L) {
    stop(sprintf("Hay %d pieza(s) interpretativa(s) que el pipeline no puede aceptar:\n",
                 length(reparos)),
         paste(reparos, collapse = "\n"),
         "\n  Todo esto se corrige en el front matter, que es lo que va entre los '---' del ",
         "principio del archivo.", call. = FALSE)
  }

  piezas <- lapply(piezas, normalizar_pieza)

  # Dos piezas con el mismo nombre de archivo en carpetas distintas producen el
  # mismo slug: la segunda pagina sobreescribe a la primera y una pieza firmada
  # desaparece del sitio sin que nadie lo note. El README dice que una pieza
  # validada "puede quedarse donde esta o moverse", asi que copiar en vez de mover
  # produce exactamente este par.
  slugs <- vapply(piezas, slug_pieza, character(1))
  if (anyDuplicated(slugs) > 0L) {
    choques <- unique(slugs[duplicated(slugs)])
    detalle <- vapply(choques, function(s) paste0(
      "  todas estas piezas se llamarían `", s, "`:\n",
      paste0("    - ", vapply(piezas[slugs == s], rel, character(1)), collapse = "\n")),
      character(1))
    stop("Hay piezas distintas que producirían la misma página:\n",
         paste(detalle, collapse = "\n"),
         "\n  La página se nombra por el nombre del archivo, sin la carpeta. Renombra una de ",
         "ellas.", call. = FALSE)
  }

  publicables <- Filter(function(p) identical(p[["estado"]], "validada") && firmada(p), piezas)

  # La vigencia de una norma la dice su pagina, y cambia. Las fichas sembradas antes
  # de 2027 la traen copiada («vigente», sin que nadie lo hubiera comprobado): una
  # firmada asi contradiria al sitio en la pagina de al lado.
  copiada <- Filter(function(p) any(grepl("^\\s*-\\s*\\*\\*Vigencia:", unlist(strsplit(p[["cuerpo"]], "\n")))),
                    publicables)
  if (length(copiada) > 0L) {
    stop("Hay piezas firmadas que repiten la vigencia de la norma:\n",
         paste0("  ", vapply(copiada, rel, character(1)), collapse = "\n"),
         "\n  Borra la línea que empieza con «- **Vigencia:**». La vigencia cambia con el tiempo, ",
         "y la\n  dice la página de la norma, que la ficha ya enlaza.", call. = FALSE)
  }

  # Compuerta de anclas. Solo sobre lo PUBLICABLE: abortar el pipeline entero por
  # un borrador que nadie ha firmado pararia el trabajo diario del equipo. Sobre
  # los borradores se avisa, que es lo que convierte el aviso en tarea.
  malas_de <- function(p) Filter(function(f) !ancla_resuelve(f, anclas), fuentes_en_forma(p))
  rotas_pub <- unlist(lapply(publicables, function(p) {
    malas <- malas_de(p)
    if (length(malas) == 0L) return(NULL)
    paste0("  ", rel(p), "\n",
           paste0("    - `", vapply(malas, rotulo_ancla, character(1)), "`", collapse = "\n"))
  }))
  if (length(rotas_pub) > 0L) {
    stop("Hay piezas validadas cuyas `fuentes` no apuntan a un artículo que exista:\n",
         paste(rotas_pub, collapse = "\n"),
         "\n  El ancla se escribe `<norma>.html#<id del artículo>`, y `norma` y `articulo` de ",
         "esa misma\n  entrada tienen que decir lo mismo que el ancla. Ábrela en la página de la ",
         "norma para\n  comprobar el id, o quita la fuente.", call. = FALSE)
  }
  borradores <- Filter(function(p) !identical(p[["estado"]], "validada"), piezas)
  rotas_bor <- unlist(lapply(borradores, function(p) {
    malas <- malas_de(p)
    if (length(malas) == 0L) return(NULL)
    sprintf("%s -> %s", rel(p),
            paste(vapply(malas, rotulo_ancla, character(1)), collapse = ", "))
  }))
  if (length(rotas_bor) > 0L) {
    n_anclas <- sum(vapply(borradores, function(p) length(malas_de(p)), integer(1)))
    log_msg(sprintf(paste0("Anclas que no resuelven en %d borrador(es), %d ancla(s) en total: %s. ",
                           "Hay que corregirlas ANTES de validarlos."),
                    length(rotas_bor), n_anclas, paste(rotas_bor, collapse = "; ")),
            nivel = "WARN", origen = ORIGEN)
  }

  log_msg(sprintf("Piezas interpretativas: %d en total, %d validadas y publicables.",
                  length(piezas), length(publicables)), origen = ORIGEN)
  publicables
}

pagina_pieza <- function(p) {
  fuentes <- if (is.null(p[["fuentes"]]) || length(p[["fuentes"]]) == 0L) character(0) else
    vapply(p[["fuentes"]], function(f)
      sprintf("- [%s, %s](%s)", f[["norma"]], f[["articulo"]], f[["ancla"]]), character(1))

  # El cuerpo de la pieza SI se indexa (E-c del ensayo v6). Hasta v6 solo
  # pagina_norma() emitia data-pagefind-body, asi que una pieza validada se
  # publicaba y no se podia encontrar buscando: medido en el ensayo, 25 de 49
  # paginas indexadas y 0 URLs de pieza en el indice. El equipo va a validar una
  # FAQ sobre expulsion esperando encontrarla al buscar "expulsion".
  #
  # Los filtros van con el cuerpo y no son decorativos: Pagefind excluye de una
  # faceta las paginas que no declaran su valor, asi que una pieza indexada SIN
  # filtros aparece en la busqueda libre y DESAPARECE en cuanto alguien usa
  # cualquier filtro. La faceta `fuente` tenia un unico valor (`normativa`); la
  # pieza aporta el segundo, que es justo la distincion que importa al lector:
  # texto legal frente a lectura del equipo.
  filtros <- c(paste0("tipo:", unname(TIPOS_PIEZA[[p[["tipo"]]]])),
               "fuente:interpretación institucional")
  if (escalar_texto(p[["tema"]])) filtros <- c(filtros, paste0("tema:", p[["tema"]]))

  c("---",
    paste("title:", escalar_yaml(p[["titulo"]])),
    titulo_pestana(p[["titulo"]]),
    paste("subtitle:", escalar_yaml(unname(TIPOS_PIEZA[[p[["tipo"]]]]))),
    "toc: true",
    "---",
    "",
    # La cabecera de firma queda FUERA del cuerpo indexado, igual que la ficha de
    # la pagina de norma: es procedencia, no contenido.
    "```{=html}",
    '<div class="aviso" role="note">',
    sprintf("<p><strong>Interpretación institucional.</strong> La validó %s%s. No es texto normativo, sino una lectura del equipo de convivencia. Cada afirmación enlaza al artículo que la respalda.</p>",
            escapar_html(as.character(p[["validado_por"]])),
            if (!is.null(p[["fecha_validacion"]])) paste0(" el ", fecha_en_palabras(p[["fecha_validacion"]])) else ""),
    "</div>",
    "```",
    "",
    # HTML crudo y no `:::`, por lo mismo que en pagina_norma(): con `:::` los
    # encabezados de la pieza no entran al indice lateral.
    "```{=html}",
    sprintf('<div class="pieza" data-pagefind-body="true" data-pagefind-meta="pieza:%s">',
            escapar_html(gsub('"', "", as.character(p[["titulo"]])))),
    sprintf('<span data-pagefind-filter="%s"></span>', escapar_html(filtros)),
    dato_buscador("linea", paste0("Interpretación institucional: ", unname(TIPOS_PIEZA[[p[["tipo"]]]]))),
    "```",
    "",
    p[["cuerpo"]],
    "",
    "```{=html}", "</div>", "```",
    "",
    # La lista de fuentes queda FUERA del indice, por el mismo motivo por el que
    # el bloque de relacionados de la pagina de norma tambien lo esta: son slugs y
    # numeros de articulo, y buscar "ley_20536" empezaria a devolver piezas cuyo
    # unico vinculo con el termino es su pie de fuentes.
    if (length(fuentes) > 0L) c("## Fuentes", "", fuentes, "") else NULL) |>
    paste(collapse = "\n")
}

# ---- Paginas tematicas -------------------------------------------------------
# Una pagina por tema, que cruza lo que dicen TODAS las fuentes sobre el. Es la
# hermana navegable del buscador: sirve para la pregunta "que dice la normativa
# sobre celulares", que no se responde bien escribiendo una palabra suelta.
#
# El orden de las capas es la jerarquia normativa (ley -> reglamento -> acto
# administrativo -> interpretacion), no el alfabeto ni la relevancia: leer un
# dictamen antes que la ley que interpreta invierte el razonamiento juridico.
CAPAS_TEMA <- list(
  list(id = "leyes",      titulo = "Leyes",                          tipos = c("ley")),
  list(id = "codigos",    titulo = "Códigos",                        tipos = c("codigo")),
  list(id = "reglamento", titulo = "Decretos y decretos con fuerza de ley", tipos = c("dfl", "dto")),
  list(id = "actos",      titulo = "Circulares y resoluciones",      tipos = c("circular", "rex")),
  list(id = "dictamenes", titulo = "Dictámenes",                     tipos = c("dictamen")),
  list(id = "orientan",   titulo = "Lo que orienta y no obliga",     tipos = TIPOS_QUE_ORIENTAN)
)

TOPE_EXTRACTO <- 700L

# Extracto textual: el PRIMER bloque de la norma que menciona el tema, entero.
# No una ventana de N caracteres alrededor de la palabra: recortar por posicion
# parte frases a la mitad y produce exactamente la "elipsis enganosa" que el
# invariante de contenido prohibe. Un parrafo entero nunca miente por recorte.
# Si el parrafo es larguisimo se corta en el ultimo punto antes del tope y se
# marca el corte, con el enlace al articulo completo siempre a la vista.
# Una nota al pie menciona el tema, pero no lo trata: su numero es el de una llamada en alto.
es_nota_al_pie <- function(bloque, texto) {
  numero <- regmatches(bloque, regexpr("^[0-9]{1,3}(?= )", bloque, perl = TRUE))
  length(numero) == 1L && grepl(chartr("0123456789", "\u2070\u00b9\u00b2\u00b3\u2074\u2075\u2076\u2077\u2078\u2079", numero), texto, fixed = TRUE)
}
extracto_tematico <- function(n, claves) {
  plano_de <- function(x) tolower(stringi::stri_trans_general(x, "Latin-ASCII"))
  patron <- paste0("\\b(?:", paste(vapply(claves, function(k)
    gsub("([.|()\\^{}+$*?\\[\\]])", "\\\\\\1", k), character(1)), collapse = "|"), ")")
  # Se buscan primero los ARTICULOS y solo despues el resto de los segmentos. El
  # preambulo suele contener el titulo de la norma y por lo tanto casi siempre
  # menciona el tema: sin esta preferencia, la pagina tematica de TEA mostraba
  # como extracto la ficha bibliografica de la ley 21.545 en vez de su articulado.
  # Es literal en ambos casos, pero uno responde la pregunta y el otro no.
  segmentos <- c(Filter(function(x) isTRUE(x$es_articulo), n$articulos),
                 Filter(function(x) !isTRUE(x$es_articulo), n$articulos))
  for (seg in segmentos) {
    # De un articulo transcrito, solo lo suyo: lo que sigue es de la ley que lo trae.
    suyo <- if (is.null(seg$ajeno)) seg$texto else partes_ajeno(seg$texto)$transcrito
    for (bloque in strsplit(suyo, "\n\n", fixed = TRUE)[[1]]) {
      if (!nzchar(trimws(bloque)) || es_nota_al_pie(bloque, seg$texto)) next
      if (!grepl(patron, plano_de(bloque), perl = TRUE)) next
      texto <- trimws(bloque)
      cortado <- FALSE
      if (nchar(texto) > TOPE_EXTRACTO) {
        recorte <- substr(texto, 1, TOPE_EXTRACTO)
        ultimo <- max(c(0L, unlist(gregexpr("[.;] ", recorte))))
        texto <- if (ultimo > 200L) substr(recorte, 1, ultimo) else recorte
        cortado <- TRUE
      }
      return(list(id = seg$id, etiqueta = seg$etiqueta, texto = texto, cortado = cortado))
    }
  }
  NULL
}

ficha_tematica <- function(n, claves) {
  ex <- extracto_tematico(n, claves)
  norma_en_listado(n, ademas = if (is.null(ex)) {
    '<p class="linea">Trata el tema en varias partes del documento. Para leerlo en contexto, abra la norma.</p>'
  } else c(
    sprintf('<blockquote class="extracto"><p>%s%s</p></blockquote>',
            escapar_html(ex$texto), if (ex$cortado) " […]" else ""),
    sprintf('<p class="leer-contexto"><a href="%s.html#%s">Leer en contexto: %s</a></p>',
            n$slug, ex$id, escapar_html(titulo_para_leer(ex$etiqueta)))))
}

pagina_tema <- function(tema, normas_tema, claves) {
  # Un tipo sin capa se contaria arriba y no se mostraria abajo, sin que nadie lo note.
  sin_capa <- setdiff(vapply(normas_tema, function(n) n$tipo, character(1)),
                      unlist(lapply(CAPAS_TEMA, function(capa) capa$tipos)))
  if (length(sin_capa) > 0L)
    stop("el tipo «", sin_capa[1], "» no tiene capa en CAPAS_TEMA: sus normas no se verían en la página del tema")
  # Dentro de cada capa, las que dejaron de regir van al final con su aviso: siguen
  # siendo parte de la historia del tema, pero no son lo que hay que aplicar hoy.
  cuerpo <- unlist(lapply(CAPAS_TEMA, function(capa) {
    del_capa <- Filter(function(n) n$tipo %in% capa$tipos, normas_tema)
    if (length(del_capa) == 0L) return(NULL)
    fuera <- vapply(del_capa, dejo_de_regir, logical(1))
    del_capa <- c(del_capa[!fuera], del_capa[fuera])
    c(sprintf("## %s {#%s}", capa$titulo, capa$id),
      "",
      "```{=html}",
      unlist(lapply(del_capa, ficha_tematica, claves = claves)),
      "```",
      "")
  }))

  c("---",
    paste("title:", escalar_yaml(con_mayuscula(tema))),
    titulo_pestana(con_mayuscula(tema)),
    paste("subtitle:", escalar_yaml(paste(contar_documentos(normas_tema),
      if (length(normas_tema) == 1L) "trata este tema" else "tratan este tema"))),
    "toc: true",
    'toc-title: "Tipos de fuente"',
    "---",
    "",
    "```{=html}",
    '<div class="aviso" role="note">',
    "<p>Cada extracto es un párrafo del documento que menciona el tema, sin cambios, ",
    "y enlaza al artículo completo. Las secciones siguen la jerarquía normativa. Qué norma ",
    "entra en cada tema lo decide una lista de palabras clave, no una lectura interpretativa.</p>",
    if (any(vapply(normas_tema, function(n) identical(n$origen_texto, "ocr_pendiente_revision"), logical(1))))
      "<p>En una transcripción sin revisar, el extracto puede traer errores de lectura. Para citar, use el PDF.</p>",
    "</div>",
    "```",
    "",
    cuerpo) |> paste(collapse = "\n")
}

# ---- Home -------------------------------------------------------------------
pagina_home <- function(cat) {
  n_orientan <- sum(vapply(cat$normas, orienta, logical(1)))
  n_normas <- length(cat$normas) - n_orientan
  n_arts   <- cat$n_articulos
  n_ocr    <- sum(vapply(cat$normas, function(x)
    identical(x$origen_texto, "ocr_pendiente_revision"), logical(1)))
  n_sin    <- sum(vapply(cat$normas, function(x)
    identical(x$vigencia$estado, "sin_confirmar"), logical(1)))

  ejemplos <- c("Revisión de mochilas", "Cancelación de matrícula", "Uso de celulares",
                "Encargado de convivencia", "Expulsión", "Identidad de género")

  c("---",
    'title: "Normativa de convivencia educativa"',
    'subtitle: "La normativa chilena que regula la convivencia escolar, artículo por artículo."',
    "toc: false",
    "---",
    "",
    "Escriba arriba lo que busca, con sus palabras. Cada resultado lleva al artículo, y la",
    "página de la norma enlaza el documento oficial. Por ejemplo:",
    "",
    paste0("- ", ejemplos),
    "",
    "## Recorrer la biblioteca",
    "",
    "[Por tipo de documento](indice-tipo.qmd), desde las leyes hasta los dictámenes.",
    "",
    "[Por tema](indice-tema.qmd), como violencia escolar, expulsiones o inclusión.",
    "",
    "[Por año](indice-anio.qmd), desde la norma más reciente.",
    "",
    "## Qué contiene",
    "",
    sprintf("%d normas y %d artículos. El texto de las normas se reproduce sin editar.", n_normas, n_arts),
    if (n_orientan > 0L) sprintf(
      "Además, %d documentos que orientan y no obligan, como las orientaciones del Ministerio de Educación. No son normas, y cada uno lo dice.",
      n_orientan),
    if (n_ocr > 0L) sprintf(
      "El texto de %d documentos es una transcripción automática que nadie ha revisado todavía, y cada uno lo dice en su página.", n_ocr),
    "",
    if (n_sin > 0L) c(sprintf(
      "De %d normas todavía no se ha comprobado si siguen vigentes. Aparecen como «%s».",
      n_sin, ESTADOS_VIGENCIA[["sin_confirmar"]]), "")) |> paste(collapse = "\n")
}

# ---- Indices ----------------------------------------------------------------
# Las normas de un grupo, las que dejaron de regir al final.
lista_normas <- function(ns) {
  fuera <- vapply(ns, dejo_de_regir, logical(1))
  c("```{=html}", unlist(lapply(c(ns[!fuera], ns[fuera]), norma_en_listado)), "```", "")
}

pagina_indice <- function(titulo, subtitulo, grupos) {
  cuerpo <- unlist(lapply(names(grupos), function(g) c(paste("##", g), "", lista_normas(grupos[[g]]))))
  c("---", paste("title:", escalar_yaml(titulo)), titulo_pestana(titulo),
    paste("subtitle:", escalar_yaml(subtitulo)),
    "toc: true", "---", "", cuerpo) |> paste(collapse = "\n")
}

# ---- Pagina institucional ---------------------------------------------------
pagina_acerca <- function(cat) {
  n_ocr <- Filter(function(x)
    identical(x$origen_texto, "ocr_pendiente_revision"), cat$normas)
  con_ficha <- Filter(function(x) !is.null(x[["solo_ficha"]]), cat$normas)
  solo_ficha <- if (length(con_ficha) > 0L) c(
    "## Documentos de los que solo está la ficha",
    "",
    "Dicen qué es el documento, quién lo publica, en qué página trata cada cosa y dónde se lee.",
    "El texto no está aquí, porque quien lo escribió pide permiso para reproducirlo:",
    "",
    "```{=html}", "<ul>", vapply(con_ficha, function(n) sprintf("<li>%s</li>", enlace_norma(n$slug)), character(1)), "</ul>", "```",
    "")
  n_escaneos <- sum(vapply(n_ocr, function(x) isTRUE(x$sin_capa_texto), logical(1)))
  c("---",
    'title: "Acerca de este sitio"',
    titulo_pestana("Acerca de este sitio"),
    "toc: true",
    "---",
    "",
    "## Qué es",
    "",
    "Una biblioteca pública de la normativa chilena de convivencia escolar, del Servicio",
    "Local de Educación Pública Costa Central. Se busca por **artículo** y no por",
    "documento, porque lo que se necesita encontrar es qué artículo de qué norma responde,",
    "no un PDF de cincuenta páginas.",
    "",
    "## Qué significa cada aviso",
    "",
    "**Vigente, versión del:** Se comprobó en Ley Chile que la norma rige. La fecha es la que da",
    "Ley Chile para el texto que se muestra. La ficha de cada norma dice qué día se comprobó.",
    "En una circular, una resolución o un dictamen dice solo «Vigente», y la ficha dice con qué",
    "documento oficial se comprobó.",
    "",
    "**Vigencia sin confirmar:** Nadie ha comprobado todavía si la norma sigue vigente, o si el",
    "texto cargado es su última versión. Antes de usarla, revísela en",
    "[Ley Chile](https://www.bcn.cl/leychile) o en la",
    "[Superintendencia de Educación](https://www.supereduc.cl).",
    "",
    "**Sustituido:** Otra norma ocupó su lugar. Se conserva como referencia histórica.",
    "",
    "**Sin efecto:** Una norma posterior la dejó sin efecto. También se conserva como referencia.",
    "",
    "**Anterior a una ley:** Sigue citándose, pero una ley posterior cambió aquello de lo que",
    "habla. El aviso nombra esa ley.",
    "",
    "**No es una norma:** Es una orientación o un protocolo. Explica o sirve de modelo, pero no",
    "obliga. Para citar una obligación se usa la norma, que el aviso enlaza cuando está aquí.",
    "",
    "**Solo el extracto** o **Lámina informativa:** Lo que está cargado no es la norma completa.",
    "",
    "**Selección de artículos:** De un código se muestran solo los artículos que pueden aparecer en",
    "una situación de convivencia. El aviso enlaza el código completo.",
    "",
    "**Transcripción sin revisar:** El texto lo leyó un programa a partir de un escaneo. Puede",
    "traer letras cambiadas o faltarle líneas. No es una cita textual.",
    "",
    "## Qué dice la línea bajo un artículo",
    "",
    "**Última modificación:** La norma más reciente que cambió ese artículo, según Ley Chile.",
    "",
    "**Se cita como:** Una ley que modifica a otra transcribe los artículos nuevos. Ese artículo es",
    "de la otra norma, y ahí se cita. Si después cambió, la línea lleva al que rige. Donde termina",
    "lo transcrito, otra línea avisa que sigue la ley.",
    "",
    "**Este artículo cambió otra norma:** Muestra lo que esa ley agregó o reemplazó el día en que",
    "se dictó. Pudo cambiar después. Si la otra norma está completa aquí, la línea lleva a ella.",
    "Si no, antes de usarla hay que revisarla en Ley Chile.",
    "",
    "**En los establecimientos de los Servicios Locales rige otro:** Unos pocos artículos tienen dos",
    "textos. El general vale para los demás establecimientos. El otro, que está debajo, rige desde",
    "que el establecimiento pasó a un Servicio Local. Si un artículo solo existe para ellos, lo dice.",
    "",
    "## De dónde sale el texto",
    "",
    "De los documentos oficiales publicados por la Biblioteca del Congreso Nacional, el",
    "Ministerio de Educación y la Superintendencia de Educación. Cada norma enlaza el",
    "PDF del que salió su texto. Las leyes, los decretos y los códigos se usan en la versión de",
    "Ley Chile sin notas al margen, para que no se mezclen con el articulado.",
    "",
    "## Qué se le hace al texto y qué no",
    "",
    "**No se hace:** Resumir, parafrasear, interpretar, corregir erratas, actualizar",
    "redacciones ni reordenar. Lo que se lee aquí es lo que dice el documento, incluidas",
    "sus erratas de origen. El título que viene en mayúsculas se muestra en minúsculas y con",
    "sus tildes. El oficial, tal como viene, está en la ficha de cada norma.",
    "",
    "**Sí se hace**, y solo esto: Quitar los encabezados y pies de página que el PDF",
    "repite en cada hoja, reunir las palabras que el PDF corta con guion al final de",
    "línea, y reunir en un párrafo las líneas que el PDF partió por ancho de columna.",
    "Son artefactos de maquetación, no texto de la norma. En las circulares largas y las",
    "orientaciones, cada nota al pie va al final de la sección que la llama, las tablas se leen",
    "celda por celda, y el nombre de una sección abrevia un título largo. Si de una orientación",
    "faltan páginas, como los créditos o un anexo, su ficha dice cuáles.",
    "",
    solo_ficha,
    "## Documentos escaneados y transcripción automática",
    "",
    sprintf("Hay %d documentos cuyo texto no se puede citar. %s",
            length(n_ocr), paste(c(
              sprintf("De ellos, %d son escaneos: El PDF trae la fotografía de las páginas.", n_escaneos),
              if (length(n_ocr) > n_escaneos)
                paste(if (length(n_ocr) - n_escaneos == 1L) "El otro trae" else "Los demás traen",
                      "un texto que ya venía de un reconocimiento automático.")), collapse = " ")),
    "Lo que se lee de todos es una **transcripción automática** que nadie ha revisado todavía:",
    "",
    "```{=html}",
    "<ul>",
    vapply(n_ocr, function(n) sprintf("<li>%s</li>", enlace_norma(n$slug)), character(1)),
    "</ul>",
    vapply(Filter(function(n) any(vapply(n$articulos, function(a) isTRUE(a$transcrita), logical(1))), normas), function(n)
      sprintf("<p>En la %s, además, hay %d secciones que salen de páginas escaneadas. Tampoco se pueden citar, y cada una lo dice.</p>",
              enlace_norma(n$slug), sum(vapply(n$articulos, function(a) isTRUE(a$transcrita), logical(1)))), character(1)),
    "```",
    "",
    "Se publica con su aviso para que el documento se pueda encontrar y recorrer. Para citar,",
    "vale el PDF. Una transcripción pasa a revisada solo cuando una persona la lee página por",
    "página contra el PDF. Ningún programa puede hacer ese cambio.",
    "",
    "## Cuando falta un dato",
    "",
    "Cuando el título o el año de una norma no se pueden derivar del documento sin",
    "adivinar, el sitio lo dice en la ficha en vez de rellenarlo. Un año inventado es peor",
    "que un campo vacío.",
    "",
    "## Cómo se construye",
    "",
    "Un programa en R lee los PDF, limpia el texto, lo separa por artículo y guarda un archivo",
    "de datos por norma. De esos archivos salen estas páginas y el índice de búsqueda.",
    "Cada cambio vuelve a construir el sitio completo. Lo que se ve aquí siempre sale de ese",
    "programa, nunca de una edición a mano.",
    "",
    "[El código es público](https://github.com/tomgc/slep_normativa_convivencia).",
    "") |> paste(collapse = "\n")
}

# ---- Corrida ----------------------------------------------------------------
cat_json <- jsonlite::fromJSON(ruta_datos("catalogo.json"), simplifyDataFrame = FALSE)
normas <- lapply(cat_json$normas, function(x)
  jsonlite::fromJSON(ruta_normas(paste0(x$slug, ".json")), simplifyDataFrame = FALSE))

RELACIONES <- jsonlite::fromJSON(ruta_datos("relaciones.json"),
                                 simplifyDataFrame = FALSE)$relaciones

for (n in normas) assign(n$slug, nombre_corto(n), envir = NOMBRES)
for (n in normas) if (!is.null(n$id_ley_chile))
  assign(as.character(n$id_ley_chile), n$slug, envir = SLUG_LEY_CHILE)
for (n in normas) if (n$vigencia$estado %in% ESTADOS_CON_AVISO)
  assign(n$slug, n$vigencia$rotulo, envir = ESTADO_CON_AVISO)

destino <- ruta_sitio_src()
if (fs::dir_exists(destino)) fs::dir_delete(destino)
fs::dir_create(destino)

# Los PDF viajan al sitio: la ficha de cada norma enlaza el documento oficial y
# ese enlace tiene que resolver en GitHub Pages, no solo en el repositorio.
fs::dir_create(file.path(destino, "pdf"))
fs::file_copy(ruta_normativa(unlist(lapply(Filter(function(n) is.null(n[["enlace_oficial"]]), normas), function(n) n[["pdf"]]))),
              file.path(destino, "pdf"))

fs::file_copy(here::here("_quarto.yml"), file.path(destino, "_quarto.yml"))
fs::file_copy(
  fs::dir_ls(here::here("30_procesamiento", "34_plantillas_sitio")),
  destino
)

# Las piezas firmadas se leen aqui, y no al escribir sus paginas mas abajo, porque su
# tipo es una de las opciones del filtro.
piezas <- cargar_piezas(anclas_disponibles(normas))

# ---- Filtros del buscador ----------------------------------------------------
# Las opciones salen de los mismos datos que los filtros que cada pagina declara
# (`filtros`, en pagina_norma): una lista escrita a mano ofreceria opciones que no
# encuentran nada. Cada opcion es [valor que espera Pagefind, texto que se lee].
opcion <- function(x) lapply(x, function(v) c(v, con_mayuscula(v)))
valores <- function(campo) unique(unlist(lapply(normas, function(n) n[[campo]])))
filtros_buscador <- list(
  tipo = opcion(c(
    unname(TIPOS_NORMA[intersect(ORDEN_TIPOS, valores("tipo"))]),
    unname(TIPOS_PIEZA[intersect(names(TIPOS_PIEZA), vapply(piezas, function(p) p[["tipo"]], character(1)))]))),
  tema = opcion(sort(valores("tema"))),
  anio = opcion(c(
    as.character(sort(valores("anio"), decreasing = TRUE)),
    if (any(vapply(normas, function(n) is.null(n[["anio"]]), logical(1)))) "sin año determinado"))
)

# ---- Datos del buscador en la copia publicada de la plantilla ---------------
# La plantilla viaja con un marcador y NO con los datos: asi los alias, el tope de
# sub-resultados y el resto de parametros viven en un solo lugar
# (10_utils/10_configuracion.R) y no en el cuerpo de un archivo HTML, donde nadie
# los encuentra y donde el instrumento de medicion no puede leerlos.
#
# Se inyectan aqui, en la COPIA, y nunca en la plantilla del repositorio: el
# generador no edita sus propias fuentes. Si alguien abre la plantilla del
# repositorio en un navegador, el marcador no es JSON valido, DATOS queda en null
# y el buscador se degrada a la consulta sin expansion en vez de romperse.
#
# El JSON no puede contener '</script>' porque cerraria el bloque antes de tiempo;
# la guarda de abajo lo comprueba en vez de confiar en que ningun alias lo traiga.
datos_buscador <- list(
  tope_sub_resultados   = TOPE_SUB_RESULTADOS,
  pagina_resultados     = PAGINA_RESULTADOS,
  tope_variantes        = TOPE_VARIANTES_CONSULTA,
  tope_paginas_variante = TOPE_PAGINAS_POR_VARIANTE,
  largo_raiz            = LARGO_RAIZ_ALIAS,
  palabras_vacias       = PALABRAS_VACIAS_CONSULTA,
  raices_comunes        = RAICES_COMUNES_ALIAS,
  filtros               = filtros_buscador,
  # El nombre con que el filtro conoce el tema de cada entrada de ALIAS_CONSULTA.
  temas                 = as.list(temas_de_entradas()),
  hay_otros             = length(piezas) > 0L || any(vapply(normas, orienta, logical(1))),
  alias = unname(Map(function(e, a) c(e, a),
                     ALIAS_CONSULTA[["entrada"]], ALIAS_CONSULTA[["alias"]]))
)
json_buscador <- as.character(jsonlite::toJSON(datos_buscador, auto_unbox = TRUE))
stopifnot(!grepl("</script", json_buscador, fixed = TRUE))

ruta_busqueda <- file.path(destino, "busqueda.html")
plantilla <- readLines(ruta_busqueda, warn = FALSE)
i_marca <- grep("/*DATOS_BUSCADOR*/", plantilla, fixed = TRUE)
stopifnot(length(i_marca) == 1L)
partes <- strsplit(plantilla[[i_marca]], "/*DATOS_BUSCADOR*/", fixed = TRUE)[[1]]
plantilla[[i_marca]] <- paste0(partes[[1]], json_buscador,
                               if (length(partes) > 1L) partes[[2]] else "")
writeLines(plantilla, ruta_busqueda)
log_msg(sprintf("Buscador: %d alias de %d entradas inyectados en la plantilla (%d bytes de JSON).",
                nrow(ALIAS_CONSULTA), length(unique(ALIAS_CONSULTA[["entrada"]])),
                nchar(json_buscador)), origen = ORIGEN)

# Un aviso que se declara y no se ve es peor que no tenerlo: quien lo escribio cree que esta.
# Las paginas transcritas no mostraban los de sus paginas, y nada lo decia.
for (n in normas) {
  pagina <- pagina_norma(n)
  rotulos <- unlist(lapply(c(n$avisos, lapply(n$articulos, function(a) a[["aviso"]])), function(a) a[["rotulo"]]))
  for (r in unique(rotulos)) {
    veces <- lengths(regmatches(pagina, gregexpr(sprintf("<strong>%s.</strong>", escapar_html(r)), pagina, fixed = TRUE)))
    if (veces < sum(rotulos == r))
      stop(sprintf("'%s': el aviso «%s» está declarado %d veces y la página lo muestra %d.",
                   n$slug, r, sum(rotulos == r), veces))
  }
  writeLines(pagina, file.path(destino, paste0(n$slug, ".qmd")))
}
writeLines(pagina_home(cat_json), file.path(destino, "index.qmd"))
writeLines(pagina_acerca(cat_json), file.path(destino, "acerca.qmd"))

# Indice por tipo, en el orden de jerarquia normativa que declara ORDEN_TIPOS.
por_tipo <- split(normas, vapply(normas, function(n) n$tipo, character(1)))
por_tipo <- por_tipo[intersect(ORDEN_TIPOS, names(por_tipo))]
names(por_tipo) <- unname(TIPOS_NORMA[names(por_tipo)])
writeLines(
  pagina_indice("Por tipo de documento",
                paste0("En el orden de la jerarquía normativa, desde la ley hasta la interpretación administrativa.",
                       if (any(vapply(normas, orienta, logical(1)))) " Al final, lo que orienta y no obliga."),
                por_tipo),
  file.path(destino, "indice-tipo.qmd")
)

# Indice por anio, del mas reciente al mas antiguo. Las normas sin anio
# determinado NO se ocultan: van en su propio grupo al final, para que el hueco
# sea visible y accionable en vez de invisible.
anios <- vapply(normas, function(n) if (is.null(n$anio)) NA_integer_ else n$anio, integer(1))
con_anio <- normas[!is.na(anios)]
orden <- order(-anios[!is.na(anios)])
por_anio <- split(con_anio[orden], as.character(anios[!is.na(anios)][orden]))
por_anio <- por_anio[order(as.integer(names(por_anio)), decreasing = TRUE)]
if (any(is.na(anios))) por_anio[["Sin año determinado"]] <- normas[is.na(anios)]
writeLines(
  pagina_indice("Por año", "Año de publicación. El de los dictámenes lo declara el equipo, con su fuente en la ficha de cada uno.", por_anio),
  file.path(destino, "indice-anio.qmd")
)

# Indice por tema. Una norma puede aparecer en varios temas: la clasificacion es
# por coincidencia de palabras clave del diccionario cerrado de la configuracion,
# no una taxonomia excluyente.
# ---- Temas: una pagina por tema + el directorio que las enlaza --------------
temas <- sort(unique(unlist(lapply(normas, function(n) n$tema))))
por_tema <- setNames(
  lapply(temas, function(t) Filter(function(n) t %in% n$tema, normas)),
  temas
)

for (t in temas) {
  claves <- TEMAS_PALABRAS_CLAVE[[t]]
  if (is.null(claves)) claves <- t   # tema aportado por curaduria, sin diccionario
  writeLines(pagina_tema(t, por_tema[[t]], claves),
             file.path(destino, paste0(slug_tema(t), ".qmd")))
}

# El indice de temas deja de ser una lista plana de normas y pasa a ser el
# directorio de las paginas tematicas: es la puerta hermana del buscador que pide
# el encargo, y repetir aqui el listado completo duplicaria lo que cada pagina ya
# muestra mejor.
filas_tema <- vapply(temas, function(t) {
  ns <- por_tema[[t]]
  sprintf("| [%s](%s.qmd) | %d | %s |", con_mayuscula(t), slug_tema(t), length(ns),
          paste(sort(unique(vapply(ns, function(n) n$tipo_etiqueta, character(1)))), collapse = ", "))
}, character(1))

sin_tema <- Filter(function(n) length(n$tema) == 0L, normas)
writeLines(
  c("---",
    'title: "Temas"',
    titulo_pestana("Temas"),
    'subtitle: "Qué dice cada norma de la biblioteca sobre una misma materia."',
    "toc: false",
    "---",
    "",
    "| Tema | Documentos | Tipos de fuente |",
    "|:---|:---:|:---|",
    filas_tema,
    "",
    if (length(sin_tema) > 0L) c(
      "## Sin tema asignado",
      "",
      lista_normas(sin_tema),
      "En su texto no aparece ninguna de las palabras clave, o todavía no tiene texto.",
      "") else NULL,
    "",
    "```{=html}",
    '<p class="procedencia">Los temas los asigna un programa con una lista de palabras clave. Una norma puede estar en varios.</p>',
    "```",
    ""),
  file.path(destino, "indice-tema.qmd")
)

# ---- Piezas interpretativas: solo las validadas ------------------------------
for (p in piezas) {
  writeLines(pagina_pieza(p), file.path(destino, paste0(slug_pieza(p), ".qmd")))
}

n_piezas <- length(piezas)
if (n_piezas > 0L) {
  por_tipo_pieza <- split(piezas, vapply(piezas, function(p) p[["tipo"]], character(1)))
  por_tipo_pieza <- por_tipo_pieza[intersect(names(TIPOS_PIEZA), names(por_tipo_pieza))]
  writeLines(
    c("---",
      'title: "Fichas, preguntas frecuentes y glosario"',
      titulo_pestana("Fichas, preguntas frecuentes y glosario"),
      'subtitle: "Piezas interpretativas validadas por el equipo de convivencia."',
      "toc: true",
      "---",
      "",
      "```{=html}",
      '<div class="aviso" role="note">',
      "<p><strong>Interpretación institucional.</strong> Lo que sigue no es texto normativo. ",
      "Son lecturas del equipo de convivencia, cada una firmada por quien la validó. El texto ",
      "legal está en la página de cada norma.</p>",
      "</div>",
      "```",
      "",
      unlist(lapply(names(por_tipo_pieza), function(t) c(
        paste("##", TIPOS_PIEZA[[t]]),
        "",
        vapply(por_tipo_pieza[[t]], function(p)
          sprintf("- [%s](%s.qmd), validada por %s", p[["titulo"]], slug_pieza(p),
                  as.character(p[["validado_por"]])), character(1)),
        ""))),
      ""),
    file.path(destino, "piezas.qmd"))

  # El menu gana la entrada SOLO si hay algo que enlazar. Un enlace a una
  # seccion vacia le dice al usuario que existe contenido que no existe.
  ruta_cabecera <- file.path(destino, "cabecera.html")
  cabecera <- readLines(ruta_cabecera, warn = FALSE)
  i <- grep('<a href="acerca.html">', cabecera, fixed = TRUE)
  stopifnot(length(i) == 1L)
  writeLines(append(cabecera, '    <a href="piezas.html">Fichas y preguntas frecuentes</a>', after = i - 1L),
             ruta_cabecera)
}

n_qmd <- length(fs::dir_ls(destino, glob = "*.qmd"))
esperadas <- length(normas) + length(temas) + 5L + n_piezas + (n_piezas > 0L)
log_msg(sprintf("Generadas %d páginas .qmd (%d normas + %d temas + %d piezas + home + acerca + 3 índices) en %s.",
                n_qmd, length(normas), length(temas), n_piezas, destino),
        origen = ORIGEN)
if (n_qmd != esperadas) {
  # El candado decia cuantas paginas faltaban y no CUALES, que es aritmetica de
  # programador. Los nombres esperados se derivan con las MISMAS funciones que los
  # escriben (slug_tema, slug_pieza), no con una copia del patron: una copia se
  # desalinea el dia que cambie el generador y el diagnostico pasa a mentir.
  hay <- basename(fs::dir_ls(destino, glob = "*.qmd"))
  quiere <- c(paste0(vapply(normas, function(n) n[["slug"]], character(1)), ".qmd"),
              paste0(vapply(temas, slug_tema, character(1)), ".qmd"),
              "index.qmd", "acerca.qmd", "indice-tipo.qmd", "indice-tema.qmd", "indice-anio.qmd",
              if (n_piezas > 0L) c(paste0(vapply(piezas, slug_pieza, character(1)), ".qmd"), "piezas.qmd"))
  falta <- setdiff(quiere, hay); sobra <- setdiff(hay, quiere)
  # `setdiff` pierde la MULTIPLICIDAD, y es la que explica el caso mas probable:
  # dos temas curados (o dos normas) cuyo slug coincide hacen que el bucle escriba
  # el mismo archivo dos veces, `hay` queda uno por debajo de `esperadas` y los dos
  # setdiff salen vacios. Un candado que dispara diciendo "faltan: ninguna, sobran:
  # ninguna" es exactamente el diagnostico que miente que esta ronda vino a quitar.
  # (Nota de alcance: `quiere` no incluye lo que se copia de 34_plantillas_sitio/,
  # que hoy no trae ningun .qmd; el dia que traiga uno saldra como "sobra".)
  repetidos <- unique(quiere[duplicated(quiere)])
  stop(sprintf(paste0("Se esperaban %d páginas .qmd y hay %d.\n",
                      "  Faltan: %s\n  Sobran: %s\n  Nombres repetidos: %s"),
               esperadas, n_qmd,
               if (length(falta)) paste(falta, collapse = ", ") else "ninguna",
               if (length(sobra)) paste(sobra, collapse = ", ") else "ninguna",
               if (length(repetidos)) paste(repetidos, collapse = ", ") else "ninguno"))
}
