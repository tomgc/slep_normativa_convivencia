# =============================================================================
# 33_relaciones.R
# -----------------------------------------------------------------------------
# Proposito: derivar 40_salidas/datos/relaciones.json, el insumo del bloque
#            "Normas y articulos relacionados" de cada pagina.
#
# LAS RELACIONES SON DATOS, NO TEXTO GENERADO (invariante del proyecto). Cada
# relacion tiene un tipo declarado y su explicacion se compone por PLANTILLA
# desde ese tipo, con los campos que la propia relacion trae. En ningun punto se
# redacta prosa libre sobre el contenido de las normas: una frase inventada sobre
# que dice una ley, en un sitio institucional, es exactamente el riesgo que este
# proyecto existe para no correr.
#
# Cada tipo es medible y auditable:
#
#   (La explicacion describe el rol del DESTINO de la relacion, porque el destino
#    es lo que rotula el enlace en la pagina. Redactada desde el sujeto se leia al
#    reves: "Dictamen 078 - Sustituida por esta norma".)
#
#   sustitucion  Se lee del campo `vigencia`, que a su vez sale de la curaduria
#                humana con procedencia obligatoria. Es la relacion mas fuerte:
#                cambia que norma hay que aplicar.
#   modificacion La norma B cambio articulos de la norma A. Lo dicen las notas al margen
#                de Ley Chile, guardadas como dato (10_utils/10_ley_chile.R). Antes se
#                leia de rebote, como una cita, porque la nota venia dentro del texto. Entre
#                resoluciones, que no estan en Ley Chile, lo declara la curaduria.
#   remision     La norma A cita el numero de la norma B en el texto de uno de
#                sus articulos. Se mide con un patron por norma que exige la
#                PALABRA del tipo junto al numero ("ley 20.370", "dictamen N° 65"),
#                nunca el numero suelto. Si la cita trae ANIO y no coincide con el
#                de la norma de destino, se descarta: es otra norma homonima. Las
#                citas sin anio se conservan, con su texto literal a la vista.
#   tema         Comparten temas del diccionario. Es la mas debil y la que mas
#                ruido produce, asi que se exige un minimo de temas en comun.
# =============================================================================

source(here::here("10_utils", "10_utils.R"))
instalar_si_falta(c("jsonlite", "fs", "here", "stringi"))
source(here::here("10_utils", "10_configuracion.R"))
source(here::here("10_utils", "10_citas.R"))

ORIGEN <- "33_relaciones"

# ---- Carga -------------------------------------------------------------------
cat_json <- jsonlite::fromJSON(ruta_datos("catalogo.json"), simplifyDataFrame = FALSE)
normas <- lapply(cat_json$normas, function(x)
  jsonlite::fromJSON(ruta_normas(paste0(x$slug, ".json")), simplifyDataFrame = FALSE))
names(normas) <- vapply(normas, function(n) n$slug, character(1))

log_msg(sprintf("Derivando relaciones sobre %d normas.", length(normas)), origen = ORIGEN)

# ---- (1) Sustitucion ---------------------------------------------------------
rel_sustitucion <- unlist(lapply(normas, function(n) {
  if (!identical(n$vigencia$estado, "sustituido")) return(NULL)
  list(list(desde = n$slug, hacia = n$vigencia$sustituido_por, tipo = "sustitucion",
            explicacion = "Es la norma que sustituye a esta.",
            fuente = n$vigencia$fuente))
}), recursive = FALSE)

rel_sustituye <- unlist(lapply(normas, function(n) {
  if (length(n$vigencia$sustituye_a) == 0L) return(NULL)
  lapply(n$vigencia$sustituye_a, function(s)
    list(desde = n$slug, hacia = s, tipo = "sustitucion",
         explicacion = "Es la norma sustituida por esta; se mantiene como referencia histórica.",
         fuente = normas[[s]]$vigencia$fuente))
}), recursive = FALSE)

# ---- (2bis) Mismo acto administrativo ---------------------------------------
# La curaduria puede declarar que dos archivos del corpus son el MISMO acto: la
# Resolucion Exenta 482 de 2018 es un PDF de una pagina que aprueba una circular,
# y esa circular es otro PDF de 48 paginas escaneadas. Sin la declaracion, este
# derivador los trataba como dos normas con el mismo numero y hacia dos cosas
# falsas: emitia una remision de la resolucion a su propio cuerpo (el control
# `desde == hacia` no la ve, porque los slugs difieren) y duplicaba toda cita de
# terceros al acto, una vez por archivo.
GRUPO_DE <- vapply(normas, function(n)
  if (is.null(n$grupo_acto)) NA_character_ else n$grupo_acto$id, character(1))
RESOLUCION_DE <- vapply(normas, function(n)
  if (is.null(n$grupo_acto)) NA_character_ else n$grupo_acto$resolucion, character(1))
NOTA_GRUPO <- vapply(normas, function(n)
  if (is.null(n$grupo_acto)) NA_character_ else n$grupo_acto$nota_colapso, character(1))

# Compuerta: la resolucion de cada grupo tiene que estar en el corpus. Si no,
# el enlace colapsado apuntaria a una pagina que no existe.
sin_resolucion <- setdiff(unique(RESOLUCION_DE[!is.na(RESOLUCION_DE)]), names(normas))
if (length(sin_resolucion) > 0L) {
  stop("Grupo(s) de acto cuya `resolucion` no esta en el corpus: ",
       paste(sin_resolucion, collapse = ", "))
}

mismo_grupo <- function(x, y) !is.na(GRUPO_DE[[x]]) && identical(GRUPO_DE[[x]], GRUPO_DE[[y]])

# Las fichas de los miembros se enlazan entre si declarando la relacion, con la
# explicacion compuesta por plantilla desde el ROL del destino y la procedencia
# del grupo a la vista. Sin este vinculo, colapsar las remisiones dejaria al
# cuerpo escaneado sin ninguna via de llegada desde el resto del sitio.
rel_grupo <- unlist(lapply(normas, function(n) {
  if (is.null(n$grupo_acto)) return(NULL)
  lapply(unlist(n$grupo_acto$otros_miembros), function(otro) {
    list(desde = n$slug, hacia = otro, tipo = "grupo_acto",
         explicacion = switch(normas[[otro]]$grupo_acto$rol,
           resolucion = "Es la resolución del mismo acto administrativo.",
           cuerpo     = "Es el cuerpo del mismo acto administrativo."),
         fuente = n$grupo_acto$fuente)
  })
}), recursive = FALSE)

# ---- (2ter) Modificacion ------------------------------------------------------
# Las dos puntas se unen por el identificador de Ley Chile y no por el nombre: hay mas de
# un «Decreto 19». Los articulos se nombran si son pocos; si son muchos, se cuentan.
MAX_ARTICULOS_NOMBRADOS <- 4L
ID_LEY_CHILE <- unlist(lapply(normas, function(n) n$id_ley_chile))
en_palabras <- function(x) if (length(x) < 2L) x else
  paste(paste(x[-length(x)], collapse = ", "), "y", x[length(x)])
numero_de_etiqueta <- function(x) gsub("[\u00b0\u00ba]", "", sub("^Art[i\u00ed]culo\\s+", "", x))

rel_modificacion <- list()
for (a in normas) {
  quien <- lapply(a$articulos, function(s) unlist(lapply(s$modificaciones, function(m) m$id_ley_chile)))
  for (slug_b in names(ID_LEY_CHILE)) {
    tocados <- a$articulos[vapply(quien, function(q) ID_LEY_CHILE[[slug_b]] %in% q, logical(1))]
    if (length(tocados) == 0L || identical(slug_b, a$slug)) next
    ids <- vapply(tocados, function(s) s$id, character(1))
    numeros <- numero_de_etiqueta(vapply(tocados, function(s) s$etiqueta, character(1)))
    cuales <- if (length(ids) == 1L) c("el artículo", "su artículo")
              else if (length(ids) <= MAX_ARTICULOS_NOMBRADOS) c("los artículos", "sus artículos")
    cuales <- if (is.null(cuales)) sprintf(c("%d artículos", "%d de sus artículos"), length(ids))
              else paste(cuales, en_palabras(numeros))
    rel_modificacion <- c(rel_modificacion, list(
      list(desde = a$slug, hacia = slug_b, tipo = "modificacion", articulos = I(ids),
           explicacion = sprintf("Modificó %s de esta norma.", cuales[1])),
      list(desde = slug_b, hacia = a$slug, tipo = "modificacion", articulos = I(ids),
           explicacion = sprintf("Esta norma modificó %s.", cuales[2]))))
  }
}

for (a in normas) for (m in a$modificada_por) rel_modificacion <- c(rel_modificacion, list(
  list(desde = a$slug, hacia = m$norma, tipo = "modificacion",
       explicacion = sprintf("Modificó esta norma: %s.", con_mayuscula(m$cambio)), fuente = m$fuente),
  list(desde = m$norma, hacia = a$slug, tipo = "modificacion",
       explicacion = sprintf("Esta norma la modificó: %s.", con_mayuscula(m$cambio)), fuente = m$fuente)))

# ---- (2) Remision textual ----------------------------------------------------
# Se recorre articulo por articulo para poder decir EN CUAL se cita, que es la
# mitad util de la explicacion: "remite en su articulo 5" lleva a alguna parte,
# "remite" no.
# Un grupo de acto se sondea UNA sola vez, por su resolucion. Sondear cada
# miembro por separado no solo duplicaria el resultado: el filtro de anio veria
# anios distintos para el MISMO acto (la resolucion 482 es de 2018 y su cuerpo
# escaneado no tiene anio derivable), de modo que el veredicto sobre una misma
# cita dependeria de a cual de los dos archivos se la comparara.
es_sondeable <- function(slug)
  is.na(GRUPO_DE[[slug]]) || identical(slug, RESOLUCION_DE[[slug]])

# Como se reconoce una cita, con su anio, esta en 10_utils/10_citas.R.
FORMAS_DE_CITA <- formas_de_cita(Filter(function(n) es_sondeable(n$slug), normas))

rel_remision <- list()
descartadas <- list()
for (a in normas) {
  for (slug_b in names(FORMAS_DE_CITA)) {
    # Control negativo estructural: una norma nunca se relaciona consigo misma.
    # Lo intra-grupo NO se filtra aqui: se filtra una sola vez sobre el total,
    # mas abajo, para que la regla no dependa de que cada bucle la repita.
    if (identical(slug_b, a$slug)) next
    # Un texto original no cita al refundido que lo reemplazo un año despues: trae su
    # propio nombre en el titulo. El vinculo entre los dos es la sustitucion.
    if (isTRUE(a$vigencia$texto_refundido) && identical(slug_b, a$vigencia$sustituido_por)) next
    formas <- FORMAS_DE_CITA[[slug_b]]
    encontrado <- NULL
    literal <- NA_character_
    n_citas <- 0L
    for (seg in a$articulos) {
      cita <- cita_de(seg$texto, formas)
      if (is.null(cita)) next
      if (!cita$aceptada) {
        descartadas[[length(descartadas) + 1L]] <- list(
          desde = a$slug, hacia = slug_b, cita = cita$literal,
          anio_cita = cita$anio, forma_anio = cita$forma,
          anios_norma = I(formas$anios), articulo = seg$id)
        next
      }
      n_citas <- n_citas + 1L
      if (is.null(encontrado)) { encontrado <- seg; literal <- cita$literal }
    }
    if (is.null(encontrado)) next
    # La explicacion transcribe la CITA LITERAL que disparo la relacion, no solo
    # afirma que existe. El numero por si solo no identifica una norma chilena
    # (hay un "DFL N° 1" por cada ministerio y por cada anio), asi que mostrar el
    # texto exacto es lo que permite a quien lee descartar de un vistazo una
    # coincidencia que apunta a otra norma homonima.
    # Cuando el destino es la resolucion de un grupo, el enlace representa al
    # acto COMPLETO y tiene que decirlo: sin la nota se lee como si apuntara solo
    # al PDF de una pagina, y el cuerpo de 48 quedaria invisible para quien busca
    # lo que el tercero esta citando.
    rel <- list(
      desde = a$slug, hacia = slug_b, tipo = "remision",
      articulo = encontrado$id, etiqueta_articulo = encontrado$etiqueta,
      cita_literal = literal, n_citas = n_citas,
      explicacion = sprintf("Cita «%s» en %s%s.",
                            literal, encontrado$etiqueta,
                            if (n_citas == 2L) " y en otro fragmento"
                            else if (n_citas > 2L) sprintf(" y en otros %d fragmentos", n_citas - 1L)
                            else "")
    )
    # El campo se AGREGA, no se asigna NULL: asignarlo lo escribe como {} en
    # todas las demas remisiones, y un objeto vacio en los datos es una promesa
    # de campo que ningun consumidor puede distinguir de un campo perdido.
    if (!is.na(NOTA_GRUPO[[slug_b]])) rel$nota <- NOTA_GRUPO[[slug_b]]
    rel_remision[[length(rel_remision) + 1L]] <- rel
  }
}

# ---- (3) Tema compartido -----------------------------------------------------
# Umbral de 2 temas en comun, no 1. Con uno solo, "convivencia escolar" relaciona
# practicamente todo el corpus con todo el corpus y el bloque de relacionados deja
# de informar: 25 normas relacionadas es lo mismo que ninguna.
MIN_TEMAS_COMPARTIDOS <- 2L

rel_tema <- list()
for (a in normas) {
  for (b in normas) {
    if (identical(a$slug, b$slug)) next
    comunes <- intersect(a$tema, b$tema)
    if (length(comunes) < MIN_TEMAS_COMPARTIDOS) next
    rel_tema[[length(rel_tema) + 1L]] <- list(
      desde = a$slug, hacia = b$slug, tipo = "tema",
      temas = I(comunes), n_temas = length(comunes),
      explicacion = sprintf("Comparten %d temas: %s.",
                            length(comunes), con_mayuscula(paste(comunes, collapse = ", ")))
    )
  }
}

todas <- c(rel_sustitucion, rel_sustituye, rel_grupo, rel_modificacion, rel_remision, rel_tema)

# ---- Supresion intra-grupo ---------------------------------------------------
# Entre miembros de un mismo acto administrativo el UNICO vinculo legitimo es el
# tipo `grupo_acto`. Cualquier otro seria la norma relacionandose consigo misma
# por otra via: la resolucion "citando" su propio cuerpo, o los dos archivos
# "compartiendo temas" con ellos mismos, que es literalmente lo que decia el
# sitio ("Comparten 2 temas: medidas disciplinarias, reconocimiento oficial").
#
# El filtro se aplica sobre el TOTAL, no dentro de cada derivador, a proposito:
# asi cubre los tipos que se agreguen despues sin que nadie tenga que acordarse
# de repetir el control en un bucle nuevo. Es el mismo criterio por el que la
# compuerta `auto` de aqui abajo mira el total y no cada derivador por separado.
#
# Nota: el vinculo intra-grupo se suprime del bloque de relacionados, NO de las
# paginas tematicas. Esas se arman desde el campo `tema` de cada norma y no desde
# este archivo, asi que los dos miembros siguen apareciendo cada uno con su
# extracto: el cuerpo escaneado es donde esta el texto, y esconderlo del tema
# seria esconder el contenido del acto.
intra_grupo <- Filter(function(r)
  !identical(r$tipo, "grupo_acto") && mismo_grupo(r$desde, r$hacia), todas)
todas <- Filter(function(r)
  identical(r$tipo, "grupo_acto") || !mismo_grupo(r$desde, r$hacia), todas)

if (length(intra_grupo) > 0L) {
  por_tipo_intra <- table(vapply(intra_grupo, function(r) r$tipo, character(1)))
  log_msg(sprintf("Relaciones suprimidas por unir dos archivos del mismo acto: %d (%s).",
                  length(intra_grupo),
                  paste(names(por_tipo_intra), por_tipo_intra, sep = "=", collapse = ", ")),
          origen = ORIGEN)
  for (r in intra_grupo) {
    log_msg(sprintf("  %s -> %s [%s]: %s", r$desde, r$hacia, r$tipo, r$explicacion),
            origen = ORIGEN)
  }
}

# ---- Compuertas --------------------------------------------------------------
auto <- Filter(function(r) identical(r$desde, r$hacia), todas)
if (length(auto) > 0L) {
  stop(sprintf("%d relacion(es) de una norma consigo misma. Es un defecto del derivador.",
               length(auto)))
}
huerfanas <- Filter(function(r) !(r$hacia %in% names(normas)), todas)
if (length(huerfanas) > 0L) {
  stop("Relaciones que apuntan fuera del corpus: ",
       paste(vapply(huerfanas, function(r) paste0(r$desde, " -> ", r$hacia), character(1)),
             collapse = ", "))
}

if (length(descartadas) > 0L) {
  por_forma <- table(vapply(descartadas, function(d) d$forma_anio, character(1)))
  log_msg(sprintf("Remisiones descartadas por anio discordante: %d (%s).",
                  length(descartadas),
                  paste(names(por_forma), por_forma, sep = "=", collapse = ", ")),
          nivel = "WARN", origen = ORIGEN)
  for (d in descartadas) {
    log_msg(sprintf("  %s -> %s: cita «%s» con año %d leído como %s; la norma del corpus es de %s.",
                    d$desde, d$hacia, d$cita, d$anio_cita, d$forma_anio,
                    paste(d$anios_norma, collapse = "/")),
            origen = ORIGEN)
  }
}

por_tipo <- table(factor(vapply(todas, function(r) r$tipo, character(1)),
                         levels = c("sustitucion", "grupo_acto", "modificacion", "remision", "tema")))
log_msg(sprintf("Relaciones: %d en total — %d sustitucion, %d mismo acto, %d modificacion, %d remision, %d tema.",
                length(todas), por_tipo[["sustitucion"]], por_tipo[["grupo_acto"]],
                por_tipo[["modificacion"]], por_tipo[["remision"]], por_tipo[["tema"]]),
        origen = ORIGEN)

escribir_atomico(
  list(
    generado_por = "30_procesamiento/33_relaciones.R",
    min_temas_compartidos = MIN_TEMAS_COMPARTIDOS,
    # Se registran las remisiones descartadas, no se borran en silencio: un filtro
    # que reduce resultados sin dejar rastro es indistinguible de un derivador que
    # no los encontro nunca.
    remisiones_descartadas_por_anio = length(descartadas),
    descartadas = unname(descartadas),
    # Mismo criterio para lo suprimido por intra-grupo: si el lector no ve que
    # esos vinculos existian y se quitaron a proposito, no puede distinguir la
    # supresion de un derivador que nunca los encontro.
    relaciones_suprimidas_intra_grupo = length(intra_grupo),
    suprimidas_intra_grupo = unname(intra_grupo),
    n_relaciones = length(todas),
    por_tipo = as.list(setNames(as.integer(por_tipo), names(por_tipo))),
    relaciones = unname(todas)
  ),
  ruta_datos("relaciones.json"),
  function(o, p) jsonlite::write_json(o, p, auto_unbox = TRUE, pretty = TRUE)
)
