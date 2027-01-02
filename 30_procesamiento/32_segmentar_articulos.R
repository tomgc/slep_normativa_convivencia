# =============================================================================
# 32_segmentar_articulos.R
# -----------------------------------------------------------------------------
# Proposito: texto plano -> estructura por articulo.
#            Escribe 40_salidas/datos/normas/<slug>.json (una norma por archivo)
#            y 40_salidas/datos/catalogo.json (catalogo maestro).
#            Lee 40_salidas/datos/anclas_publicadas.json, le da a cada articulo el
#            identificador con que ya se publico y agrega a la lista los nuevos.
#
# REGLA DE ORO: nada se inventa. `tipo`, `numero` y `slug` se DERIVAN del nombre
# canonico del archivo, que es la fuente que los gobierna desde T2. `titulo` y
# `anio` se extraen del propio texto cuando la estructura del documento lo
# permite sin adivinar; cuando no, quedan NULL y el slug entra a `marca_revisar`.
# Un anio plausible pero falso en una biblioteca normativa institucional es peor
# que un hueco visible.
# =============================================================================

source(here::here("10_utils", "10_utils.R"))
instalar_si_falta(c("jsonlite", "fs", "stringi", "here"))
source(here::here("10_utils", "10_configuracion.R"))
source(here::here("10_utils", "10_curaduria.R"))
source(here::here("10_utils", "10_secciones.R"))
source(here::here("10_utils", "10_anclas.R"))
source(here::here("10_utils", "10_ley_chile.R"))
source(here::here("10_utils", "10_citas.R"))
source(here::here("10_utils", "10_atribucion.R"))

ORIGEN <- "32_segmentar"

# ---- Metadatos curados por el equipo ----------------------------------------
# Lo que el pipeline no puede derivar del documento sin adivinar lo aporta una
# persona en 20_insumos/curaduria/metadatos_curados.json. Ese archivo NO lo
# escribe ningun script: es la unica manera de que una validacion humana
# sobreviva a la siguiente corrida.
cargar_curaduria <- function() {
  ruta <- ruta_insumos("curaduria", "metadatos_curados.json")
  if (!fs::file_exists(ruta)) {
    log_msg("No hay archivo de curaduria; se usan solo metadatos derivados.",
            nivel = "WARN", origen = ORIGEN)
    return(list())
  }
  jsonlite::fromJSON(ruta, simplifyDataFrame = FALSE)
}
.CUR <- cargar_curaduria()
CURADURIA <- if (is.null(.CUR[["normas"]])) list() else .CUR[["normas"]]

# Grupos de acto administrativo. Un grupo declara que dos o mas archivos del
# corpus son el MISMO acto y se declara UNA SOLA VEZ, no una vez por miembro,
# por el mismo motivo que la sustitucion: dos mitades editables por separado
# pueden afirmar cosas incompatibles y el sitio no tendria como saber cual vale.
CURADURIA_GRUPOS <- if (is.null(.CUR[["grupos_acto"]])) list() else .CUR[["grupos_acto"]]

# Las secciones de los documentos que no se cortan solos (10_utils/10_secciones.R).
SECCIONES <- leer_secciones()

# ---- Derivacion desde el nombre canonico ------------------------------------
# El nombre es <tipo>_<numero>_<materia>.pdf y T2 lo fijo con verificacion de
# md5. De ahi salen tres campos sin ninguna inferencia sobre el contenido.
#
# La curaduria puede corregir el `tipo` cuando el nombre del archivo lo trae mal (el
# Decreto 315 esta guardado como `dfl_315_...`). El nombre NO se cambia por eso: es la
# direccion de una pagina ya publicada. Exige `fuente_tipo`.
derivar_de_nombre <- function(slug, curado) {
  partes <- strsplit(slug, "_", fixed = TRUE)[[1]]
  tipo <- partes[1]
  if (!is.null(curado[["tipo"]])) {
    exigir_texto(curado[["fuente_tipo"]], slug, "`tipo` sin `fuente_tipo`")
    tipo <- curado[["tipo"]]
  }
  if (!tipo %in% names(TIPOS_NORMA)) {
    stop(sprintf("Slug '%s': el tipo '%s' no esta en TIPOS_NORMA. ", slug, tipo),
         "Renombrar el PDF, corregir la curaduria o ampliar la taxonomia en ",
         "10_utils/10_configuracion.R.")
  }
  # Un codigo no tiene numero: su archivo se llama `codigo_penal`.
  numero <- if (grepl("^[0-9]+$", partes[2])) partes[2] else NULL
  if (!is.null(curado[["nombre"]])) {
    exigir_texto(curado[["fuente_nombre"]], slug, "`nombre` sin `fuente_nombre`")
  } else if (is.null(numero)) {
    stop(sprintf("Slug '%s': sin número en el nombre del archivo ni `nombre` en la curaduría.", slug),
         call. = FALSE)
  }
  list(tipo = tipo, tipo_etiqueta = unname(TIPOS_NORMA[tipo]), numero = numero,
       nombre = curado[["nombre"]])
}

# ---- Titulo ------------------------------------------------------------------
# Dos estructuras de cabecera conviven en el corpus y cada una tiene su regla.
#
# (a) Ficha de la Biblioteca del Congreso (18 de los 24): identificador repetido,
#     titulo en versalitas en una o mas lineas, ministerio, y despues la linea
#     de publicacion, que la Biblioteca emite en DOS variantes segun el tipo de
#     norma: "Fecha Publicacion:" y "Publicacion:" a secas. El patron acepta las
#     dos; mirar solo la primera dejaba sin titulo ni anio a 6 de los 24
#     documentos, todos ellos con la ficha completa a la vista.
#     El titulo es lo que queda entre medio al descartar el
#     identificador y el ministerio.
# (b) Dictamen de la Superintendencia: empieza en "MATERIA:" y el titulo es lo
#     que va hasta la siguiente etiqueta en versalitas ("ANTECEDENTES:").
#
# Si ninguna aplica, devuelve NULL: no hay tercera via que no sea adivinar.
extraer_titulo <- function(cabecera) {
  if (length(cabecera) == 0L) return(NULL)

  idx_fecha <- grep("^(Fecha\\s+)?Publicaci[oó]n\\s*:", cabecera)
  if (length(idx_fecha) > 0L && idx_fecha[1] > 1L) {
    cand <- cabecera[seq_len(idx_fecha[1] - 1L)]
    cand <- cand[!grepl("^(Ley|Decreto|Resolución|Resolucion|DFL|D\\.F\\.L)\\b", cand)]
    cand <- cand[!grepl("^(MINISTERIO|SUPERINTENDENCIA|SUBSECRETAR)", cand)]
    cand <- cand[nzchar(cand)]
    if (length(cand) > 0L) return(paste(cand, collapse = " "))
  }

  idx_materia <- grep("^MATERIA\\s*:", cabecera)
  if (length(idx_materia) > 0L) {
    resto <- cabecera[seq(idx_materia[1], length(cabecera))]
    resto[1] <- sub("^MATERIA\\s*:\\s*", "", resto[1])
    # fin se busca sobre resto[-1], asi que su indice i corresponde a resto[i+1]:
    # el encabezado de la seccion siguiente. El titulo son las lineas resto[1..i],
    # sin incluirlo. La version anterior sumaba uno y se llevaba el encabezado
    # dentro del titulo ("... Sustituye Dictamen N° 65. ANTECEDENTES:").
    fin <- which(grepl(REGEX_ENCABEZADO_SECCION, resto[-1], perl = TRUE))
    hasta <- if (length(fin) > 0L) fin[1] else length(resto)
    cand <- resto[seq_len(hasta)]
    cand <- cand[nzchar(trimws(cand))]
    if (length(cand) > 0L) return(paste(cand, collapse = " "))
  }

  NULL
}

# ---- Anio --------------------------------------------------------------------
# UNICA fuente aceptada: la linea estructural "Fecha Publicacion: DD-MMM-AAAA"
# de la ficha de la Biblioteca del Congreso. Deliberadamente NO se busca una
# fecha suelta en el cuerpo: los dictamenes citan media docena de fechas ajenas
# (la ley que interpretan, el memo que los origina, la resolucion que los
# habilita) y cualquier heuristica que las mire acaba publicando el anio de otro
# documento como si fuera el propio. Sin la linea estructural, NULL.
extraer_anio <- function(cabecera) {
  if (length(cabecera) == 0L) return(NULL)
  linea <- grep("^(Fecha\\s+)?Publicaci[oó]n\\s*:", cabecera, value = TRUE)
  if (length(linea) == 0L) return(NULL)
  m <- regmatches(linea[1], regexpr("[0-9]{4}", linea[1]))
  if (length(m) == 0L) return(NULL)
  as.integer(m)
}

# ---- Temas -------------------------------------------------------------------
# Coincidencia de palabras clave del diccionario cerrado de 10_configuracion.R
# sobre el texto plegado a ASCII y minusculas. Reproducible y auditable: la misma
# entrada da siempre la misma salida y cualquiera puede leer por que una norma
# quedo en un tema.
asignar_temas <- function(texto) {
  plano <- tolower(stringi::stri_trans_general(texto, "Latin-ASCII"))
  # Frontera de palabra al INICIO de cada clave, no coincidencia por subcadena.
  # Con subcadena, "trans" etiquetaba como identidad de genero los 16 documentos
  # que contienen "transitorio" o "transparencia". La frontera va solo al inicio
  # y no al final a proposito: asi "expulsion" sigue encontrando "expulsiones" y
  # "neurodivergen" sigue encontrando "neurodivergente", que es justo para lo que
  # esas claves se escribieron.
  coincide <- function(clave) {
    grepl(paste0("\\b", gsub("([.|()\\^{}+$*?\\[\\]])", "\\\\\\1", clave)),
          plano, perl = TRUE)
  }
  hits <- vapply(TEMAS_PALABRAS_CLAVE,
                 function(claves) any(vapply(claves, coincide, logical(1))),
                 logical(1))
  names(TEMAS_PALABRAS_CLAVE)[hits]
}

# ---- Identificador de articulo ----------------------------------------------
# El id sale de las capturas del encabezado, no del texto libre, y pasa por
# slugificar(): la MISMA funcion que 34_generar_paginas.R usa para el ancla del
# HTML. Si los dos lados no comparten funcion, un resultado de busqueda apunta a
# un fragmento que no existe y el error no se ve hasta que alguien hace clic.
id_de_encabezado <- function(captura, transitorio) {
  numero  <- captura[2]
  # La Ñ es otra letra: sin esto, el articulo 18 Ñ tomaria el identificador del 18 N.
  sufijo  <- gsub("\u00d1", "nn", sub("^-[ \t]*", "", captura[3]), fixed = TRUE)
  marca_t <- captura[4]
  ordinal <- numero_de_ordinal(numero)
  if (!is.na(ordinal)) numero <- as.character(ordinal)
  piezas <- c("art", tolower(numero), tolower(sufijo))
  if (nzchar(marca_t) || transitorio) piezas <- c(piezas, "transitorio")
  slugificar(paste(piezas[nzchar(piezas)], collapse = "-"))
}

# ---- Nombre de un articulo ---------------------------------------------------
# Lo que el sitio imprime como titulo del articulo. No es texto legal: ese va entero
# debajo. La comilla de apertura viaja en la captura porque el patron la admite para
# llegar al articulado entrecomillado de las leyes modificatorias, y no es parte del
# nombre. La abreviatura se escribe completa, y un articulo transitorio lo dice: en la
# Ley General de Educación hay dos articulos 1.
nombre_de_articulo <- function(encabezado, transitorio) {
  x <- trimws(sub("^[\"\u201c\u00ab(]\\s*", "", trimws(encabezado)))
  x <- sub("^(?:ART|Art)[. ]\\s*", "Art\u00edculo ", x, perl = TRUE)
  x <- sub("\\.?\\s*\\b(BIS|TER|QU[A\u00c1]TER|QUINQUIES|SEXIES|SEPTIES|OCTIES)\\b", " \\L\\1", x, perl = TRUE)
  x <- sub("\\s*-\\s*(?=[A-Z0-9])", "-", x, perl = TRUE)
  if (transitorio && !grepl("transitori", x, ignore.case = TRUE)) x <- paste(x, "transitorio")
  x
}

# ---- Segmentacion ------------------------------------------------------------
segmentar <- function(texto) {
  bloques <- strsplit(texto, "\n\n", fixed = TRUE)[[1]]
  bloques <- bloques[nzchar(trimws(bloques))]
  if (length(bloques) == 0L) return(list())

  cap <- regmatches(bloques, regexec(REGEX_ENCABEZADO_ARTICULO, bloques, perl = TRUE))
  es_encabezado <- lengths(cap) > 0L
  # Despues de la firma, una ley puede traer el control del Tribunal Constitucional,
  # que enumera articulos («Artículo 129.») sin ser ninguno.
  control <- grep("^[ \t]*Tribunal Constitucional", bloques)
  if (length(control) > 0L) es_encabezado[seq_along(bloques) > control[1]] <- FALSE

  if (any(es_encabezado)) return(segmentar_por_articulos(bloques, cap, es_encabezado))

  # Dos clases de encabezado conviven en un dictamen: la etiqueta en versalitas
  # con dos puntos (MATERIA:, ANTECEDENTES:) que abre la carátula, y el numeral en
  # versalitas (1. SOBRE LAS CAUSALES...) que estructura el cuerpo. Se detectan
  # juntas: con solo la primera, el cuerpo entero quedaba en un unico segmento.
  es_seccion <- grepl(REGEX_ENCABEZADO_SECCION, bloques, perl = TRUE) |
                grepl(REGEX_ENCABEZADO_NUMERAL, bloques, perl = TRUE)
  if (sum(es_seccion) >= 2L) return(segmentar_por_secciones(bloques, es_seccion))

  # Sin articulado ni secciones: documento unico. Es el caso de las resoluciones
  # exentas de una pagina, que son un acto administrativo continuo.
  list(list(id = "documento", base = "documento", etiqueta = "Documento completo",
            es_articulo = FALSE, texto = paste(bloques, collapse = "\n\n")))
}

segmentar_por_articulos <- function(bloques, cap, es_encabezado) {
  cortes <- which(es_encabezado)
  segs <- list()
  transitorio <- FALSE

  if (cortes[1] > 1L) {
    segs[[1]] <- list(id = "preambulo", base = "preambulo",
                      etiqueta = "Encabezado y promulgación",
                      es_articulo = FALSE,
                      texto = paste(bloques[seq_len(cortes[1] - 1L)], collapse = "\n\n"))
  }

  vistos <- character(0)
  for (k in seq_along(cortes)) {
    i   <- cortes[k]
    fin <- if (k < length(cortes)) cortes[k + 1L] - 1L else length(bloques)

    # La marca de seccion transitoria puede venir en un bloque anterior al
    # encabezado: desde ahi todo lo que sigue es transitorio aunque los
    # encabezados individuales no repitan la palabra.
    ini_ventana <- if (k == 1L) 1L else cortes[k - 1L]
    if (any(grepl(REGEX_SECCION_TRANSITORIA, bloques[ini_ventana:i], perl = TRUE))) {
      transitorio <- TRUE
    }

    id <- id_de_encabezado(cap[[i]], transitorio)
    # Desambiguacion de colisiones: una ley modificatoria cita articulos de la
    # norma que modifica y el mismo numero puede aparecer dos veces. Dos anclas
    # iguales en un HTML hacen que la segunda sea inalcanzable.
    #
    # El sufijo es solo una PROPUESTA: depende de cuantos hay antes, asi que por si
    # solo no es estable. El identificador definitivo lo fija mas abajo la lista de
    # anclas publicadas (10_utils/10_anclas.R), que usa `base` para buscarlo.
    base <- id
    if (id %in% vistos) {
      id <- paste0(base, "-", sum(vistos == base) + 1L)
    }
    vistos <- c(vistos, base)

    segs[[length(segs) + 1L]] <- list(
      id = id,
      base = base,
      etiqueta = nombre_de_articulo(cap[[i]][1], transitorio),
      es_articulo = TRUE,
      texto = paste(bloques[i:fin], collapse = "\n\n")
    )
  }
  segs
}

segmentar_por_secciones <- function(bloques, es_seccion) {
  cortes <- which(es_seccion)
  segs <- list()
  if (cortes[1] > 1L) {
    segs[[1]] <- list(id = "preambulo", base = "preambulo", etiqueta = "Encabezado",
                      es_articulo = FALSE,
                      texto = paste(bloques[seq_len(cortes[1] - 1L)], collapse = "\n\n"))
  }
  vistos <- character(0)
  for (k in seq_along(cortes)) {
    i   <- cortes[k]
    fin <- if (k < length(cortes)) cortes[k + 1L] - 1L else length(bloques)
    # La etiqueta y el id se derivan de la clase de encabezado que corresponda.
    # El numeral usa "num-N" y no el titulo slugificado: los titulos de seccion de
    # un dictamen tienen setenta caracteres y producirian anclas ilegibles e
    # inestables ante la menor correccion de redaccion.
    m_num <- regmatches(bloques[i], regexec(REGEX_ENCABEZADO_NUMERAL, bloques[i], perl = TRUE))[[1]]
    if (length(m_num) > 0L) {
      etiqueta <- trimws(sub("[ ,.]+$", "", m_num[1]))
      id <- paste0("num-", m_num[2])
    } else {
      etiqueta <- trimws(sub("^[ \t]*([^:]{4,44}):.*$", "\\1", bloques[i]))
      id <- slugificar(etiqueta)
    }
    base <- id
    if (id %in% vistos) id <- paste0(id, "-", sum(vistos == id) + 1L)
    vistos <- c(vistos, id)
    segs[[length(segs) + 1L]] <- list(
      id = id, base = base, etiqueta = etiqueta, es_articulo = FALSE,
      texto = paste(bloques[i:fin], collapse = "\n\n")
    )
  }
  segs
}

# ---- Segmentacion de una transcripcion automatica ---------------------------
# El texto reconocido se segmenta por PAGINA, no por articulo, y de forma
# deliberada. Un texto que nadie ha revisado no puede presentarse con anclas
# "art-5" que lo hagan indistinguible de una cita textual verificada; la pagina,
# en cambio, es una unidad que la transcripcion si tiene y que ademas es la que
# usa quien la revisa contra el PDF.
#
# `de_resolucion`: cuantas paginas trae el PDF antes de la pagina 1 del documento, que son
# las de la resolucion que lo aprueba. La pagina se cita por el numero que lleva impreso.
segmentar_ocr <- function(texto, de_resolucion = NULL, slug = "") {
  paginas <- strsplit(texto, SEPARADOR_PAGINA_OCR, fixed = TRUE)[[1]]
  antes <- if (is.null(de_resolucion)) 0L else de_resolucion
  if (!is.numeric(antes) || length(antes) != 1L || antes != round(antes) || antes < 0 || antes >= length(paginas)) {
    stop(sprintf("Curaduria, '%s': `paginas_de_resolucion` tiene que ser un numero menor que las %d del PDF.",
                 slug, length(paginas)), call. = FALSE)
  }
  lapply(seq_along(paginas), function(i) {
    id <- if (i <= antes) sprintf("ocr-resolucion-%03d", i) else sprintf("ocr-pagina-%03d", i - as.integer(antes))
    list(id = id,
         base = id,
         etiqueta = if (i <= antes) sprintf("Resolución, página %d", i) else sprintf("Página %d", i - as.integer(antes)),
         es_articulo = FALSE,
         texto = paginas[i])
  })
}

# ---- Grupo de acto administrativo -------------------------------------------
# Dos archivos del corpus pueden ser el MISMO acto: la Resolucion Exenta 482 de
# 2018 es un PDF de una pagina que aprueba una circular, y esa circular es otro
# PDF de 48 paginas escaneadas. Sin declararlo, el derivador de relaciones los
# trata como dos normas distintas con el mismo numero: emite una remision de la
# resolucion a su propia circular (el control desde == hacia no la ve, porque los
# slugs difieren) y duplica toda cita de terceros al acto.
#
# El grupo se declara una sola vez en curaduria; el ROL de cada miembro se
# DERIVA de que slug este nombrado como `resolucion`, no se declara aparte. Un
# rol declarado dos veces es un rol que puede contradecirse.
validar_grupos_acto <- function(grupos, slugs) {
  for (id in names(grupos)) {
    g <- grupos[[id]]
    miembros <- unlist(g[["miembros"]])
    if (length(miembros) < 2L) {
      stop(sprintf("Grupo de acto '%s': %d miembro(s). Un grupo de uno no declara nada.",
                   id, length(miembros)))
    }
    fuera <- setdiff(miembros, slugs)
    if (length(fuera) > 0L) {
      stop(sprintf("Grupo de acto '%s': miembros fuera del corpus: %s.",
                   id, paste(fuera, collapse = ", ")))
    }
    if (is.null(g[["resolucion"]]) || !(g[["resolucion"]] %in% miembros)) {
      stop(sprintf("Grupo de acto '%s': `resolucion` ('%s') no esta entre sus miembros. Es el slug al que apunta el sitio cuando un tercero cita el acto: sin el, el enlace queda indefinido.",
                   id, if (is.null(g[["resolucion"]])) "NULL" else g[["resolucion"]]))
    }
    if (is.null(g[["fuente"]]) || !nzchar(g[["fuente"]])) {
      stop(sprintf("Grupo de acto '%s': sin `fuente`. La procedencia es obligatoria.", id))
    }
    if (is.null(g[["nota_colapso"]]) || !nzchar(g[["nota_colapso"]])) {
      stop(sprintf("Grupo de acto '%s': sin `nota_colapso`. Un enlace colapsado que no dice que incluye se lee como si apuntara solo a la resolucion.", id))
    }
  }
  # Un slug en dos grupos deja indefinido a donde apunta una cita al acto.
  todos <- unlist(lapply(grupos, function(g) unlist(g[["miembros"]])))
  dup <- unique(todos[duplicated(todos)])
  if (length(dup) > 0L) {
    stop("Slug declarado en mas de un grupo de acto: ", paste(dup, collapse = ", "))
  }
  invisible(TRUE)
}

grupo_acto_de <- function(slug) {
  for (id in names(CURADURIA_GRUPOS)) {
    g <- CURADURIA_GRUPOS[[id]]
    miembros <- unlist(g[["miembros"]])
    if (!slug %in% miembros) next
    return(list(
      id = id,
      rol = if (identical(slug, g[["resolucion"]])) "resolucion" else "cuerpo",
      resolucion = g[["resolucion"]],
      otros_miembros = I(setdiff(miembros, slug)),
      nota_colapso = g[["nota_colapso"]],
      fuente = g[["fuente"]]))
  }
  NULL
}

# Deriva el vinculo inverso y valida que la norma sustituta exista en el corpus.
# Sin esta comprobacion, un slug mal escrito produce una banda que enlaza a una
# pagina inexistente, y el error no aparece hasta que alguien hace clic.
derivar_sustituciones <- function(normas) {
  slugs <- vapply(normas, function(n) n$slug, character(1))
  sustituye <- setNames(vector("list", length(slugs)), slugs)
  for (n in normas) {
    if (!identical(n$vigencia$estado, "sustituido")) next
    destino <- n$vigencia$sustituido_por
    if (!destino %in% slugs) {
      stop(sprintf("Slug '%s': declara `sustituido_por: %s`, que no existe en el corpus.",
                   n$slug, destino))
    }
    # El aviso es texto escrito por una persona y el vinculo es un dato: si el aviso
    # no nombra a la norma a la que lleva el vinculo, uno de los dos esta mal.
    nombre <- nombre_del_acto(nombre_corto(normas[[match(destino, slugs)]]))
    for (k in c("texto", "corto")) {
      if (!grepl(nombre, n$avisos[[1]][[k]], fixed = TRUE)) {
        stop(sprintf("Slug '%s': su aviso de vigencia (`%s`) no nombra a «%s», que es la norma que lo sustituye.",
                     n$slug, k, nombre))
      }
    }
    sustituye[[destino]] <- c(sustituye[[destino]], n$slug)
  }
  lapply(normas, function(n) {
    n$vigencia$sustituye_a <- I(if (is.null(sustituye[[n$slug]])) character(0)
                                else sustituye[[n$slug]])
    n
  })
}

# ---- Construccion de una norma ----------------------------------------------
construir_norma <- function(meta) {
  slug <- meta$slug

  # Se lee siempre el intermedio, sin mirar si el PDF tenia capa de texto. Desde
  # que existe el reconocimiento optico, "sin capa de texto" y "sin texto" dejaron
  # de ser lo mismo: los cuatro escaneos no tienen capa y si tienen transcripcion.
  # La condicion anterior los dejaba en cero segmentos con el archivo lleno al
  # lado.
  ruta_texto <- ruta_salidas("intermedios", "texto", paste0(slug, ".txt"))
  texto <- if (fs::file_exists(ruta_texto)) {
    paste(readLines(ruta_texto, warn = FALSE), collapse = "\n")
  } else ""

  cabecera <- if (is.null(meta$cabecera)) character(0) else as.character(meta$cabecera)
  curado <- if (!is.null(CURADURIA[[slug]])) CURADURIA[[slug]] else list()
  enlace_oficial <- leer_enlace_oficial(curado[["enlace_oficial"]], slug)
  ficha <- if (!is.null(curado[["solo_ficha"]])) leer_solo_ficha(curado[["solo_ficha"]], enlace_oficial, slug)
  if (!is.null(ficha)) texto <- ficha[["texto"]]
  d <- derivar_de_nombre(slug, curado)
  vigencia <- vigencia_de(slug, vigencia_curada(slug, curado, CURADURIA_GRUPOS))
  exigir_que_orienta(slug, d$tipo, vigencia, curado[["emisor"]], curado[["fuente_emisor"]])

  titulo <- extraer_titulo(cabecera)
  anio   <- extraer_anio(cabecera)

  # El estado del texto lo declara el equipo cuando hay curaduria y el pipeline
  # cuando no. Asi 'ocr_revisado' solo puede llegar de una persona.
  origen_texto <- if (!is.null(curado[["origen_texto"]])) curado[["origen_texto"]] else meta$origen_texto
  if (!origen_texto %in% ORIGENES_TEXTO) {
    stop(sprintf("Slug '%s': origen_texto '%s' fuera del dominio declarado (%s).",
                 slug, origen_texto, paste(ORIGENES_TEXTO, collapse = ", ")))
  }
  es_ocr <- origen_texto %in% c("ocr_pendiente_revision", "ocr_revisado")

  arts <- if (!nzchar(texto)) list() else if (es_ocr) segmentar_ocr(texto, curado[["paginas_de_resolucion"]], slug)
          else if (!is.null(ficha)) list(list(id = "indice", base = "indice", etiqueta = "Qué trae y en qué página",
                                              es_articulo = FALSE, texto = texto))
          else if (!is.null(SECCIONES[[slug]])) segmentar_declaradas(texto, SECCIONES[[slug]], slug)
          else segmentar(texto)
  texto <- gsub(paste0("(?m)", REGEX_MARCA_SECCION), "", texto, perl = TRUE)
  # Los articulos que en los Servicios Locales rigen con otro texto.
  local <- curado[["servicio_local"]]
  if (!is.null(local[["articulos"]])) {
    ruta_local <- ruta_salidas("intermedios", "texto_servicio_local", paste0(slug, "_servicio_local.txt"))
    if (!fs::file_exists(ruta_local)) {
      stop(sprintf("Curaduria, '%s': declara `servicio_local` y falta su PDF, normativa_servicio_local/%s_servicio_local.pdf.",
                   slug, slug), call. = FALSE)
    }
    arts <- agregar_servicio_local(
      arts, segmentar(paste(readLines(ruta_local, warn = FALSE), collapse = "\n")), local[["articulos"]], slug)
  }
  seleccion <- aplicar_seleccion(arts, curado[["seleccion"]], slug)
  arts <- avisar_articulos(seleccion[["articulos"]], curado[["avisos_articulos"]], slug)
  # Los temas salen de lo que se publica: con el codigo entero, los 73 articulos elegidos
  # del Código Penal heredarian los temas de los demas.
  temas <- if (!nzchar(texto)) character(0) else if (is.null(seleccion[["aviso"]])) asignar_temas(texto)
           else asignar_temas(paste(vapply(arts, function(a) a[["texto"]], character(1)), collapse = "\n\n"))

  # La curaduria se SUPERPONE al dato derivado y, al hacerlo, retira la marca de
  # revision del campo que resuelve. El campo `fuente_*` viaja al JSON: un
  # metadato curado sin procedencia visible es indistinguible de uno inventado.
  #
  # SIEMPRE con [[ ]], NUNCA con $: R hace coincidencia PARCIAL de nombres con $
  # sobre listas, y `anio` es prefijo de `anios_alternativos`. Una entrada de
  # curaduria que declare solo `anios_alternativos` hacia que `curado$anio`
  # devolviera ese arreglo y sobreescribiera el anio derivado del documento. Paso:
  # la entrada del DFL 1 puso el anio de la norma en 1996 en vez de 1997 y el
  # derivador empezo a descartar las citas correctas. Lo mismo con `fuente_anio`,
  # prefijo de `fuente_anios_alternativos`. Por eso TODA lectura de la curaduria usa
  # [[ ]] en 30, 31, 32 y 33, y tambien en 00_ocr_documentos.R: `estado_curado()`
  # quedo alineado en 851f021 y las lecturas de su manifiesto de OCR en 81179e3.
  # Ninguna lectura del archivo de curaduria queda hoy por `$`.
  if (!is.null(curado[["anio"]]))   anio   <- curado[["anio"]]
  if (!is.null(curado[["titulo"]])) titulo <- curado[["titulo"]]

  revisar <- character(0)
  if (is.null(titulo)) revisar <- c(revisar, "titulo")
  if (is.null(anio))   revisar <- c(revisar, "anio")
  if (origen_texto == "sin_texto") revisar <- c(revisar, "texto")
  if (origen_texto == "ocr_pendiente_revision") revisar <- c(revisar, "texto_ocr")
  if (length(temas) == 0L && nzchar(texto)) revisar <- c(revisar, "tema")

  list(
    slug = slug,
    tipo = d$tipo,
    tipo_etiqueta = d$tipo_etiqueta,
    fuente_tipo = curado[["fuente_tipo"]],
    # Capa de fuente segun el invariante 1 de la decision de funcionalidad del
    # 2026-08-25: todo lo que el sitio muestre declara de que clase de fuente
    # viene.
    tipo_fuente = if (d$tipo %in% TIPOS_QUE_ORIENTAN) "orientación" else "normativa",
    # Quien lo escribio. Obligatorio en lo que orienta: de eso depende cuanto pesa.
    emisor = curado[["emisor"]],
    fuente_emisor = curado[["fuente_emisor"]],
    numero = d$numero,
    nombre = d$nombre,
    fuente_nombre = curado[["fuente_nombre"]],
    titulo = titulo,
    anio = anio,
    # I() marca estos dos como arreglos JSON pase lo que pase. Sin el,
    # auto_unbox = TRUE convierte un vector de largo 1 en un escalar, de modo que
    # `tema` era una lista en unas normas y un string suelto en otras, y cualquier
    # consumidor que iterara sobre el campo fallaba justo en las normas de un solo
    # tema. Lo detecto el recuento con jq del cierre.
    tema = I(temas),
    fuente_anio = if (!is.null(curado[["fuente_anio"]])) curado[["fuente_anio"]] else NULL,
    # Anios adicionales legitimos de la norma, para los textos refundidos: el
    # catalogo la ubica en uno solo, pero una cita a cualquiera de ellos apunta a
    # este mismo documento.
    anios_alternativos = I(if (!is.null(curado[["anios_alternativos"]]))
      unlist(curado[["anios_alternativos"]]) else integer(0)),
    # La procedencia viaja al JSON junto al dato, no se queda en la curaduria: la
    # ficha la imprime, y un anio de cita aceptado sin decir de donde sale es
    # indistinguible de uno inventado. Mismo trato que `fuente_anio`.
    fuente_anios_alternativos = if (!is.null(curado[["fuente_anios_alternativos"]]))
      curado[["fuente_anios_alternativos"]] else NULL,
    # Vigencia. Por defecto `sin_confirmar`. La sustitucion la declara la curaduria
    # en la norma SUSTITUIDA y una sola vez; el vinculo inverso ("sustituye a") lo
    # deriva el pipeline mas abajo, para que las dos direcciones no diverjan.
    vigencia = vigencia[setdiff(names(vigencia), "aviso")],
    # Lo que la persona tiene que leer antes que el texto. Lista vacia si no hay nada.
    avisos = c(avisos_de(slug, vigencia, curado[["alcance_texto"]], curado[["aviso_documento"]]),
               if (!is.null(seleccion[["aviso"]])) list(seleccion[["aviso"]]),
               if (!is.null(local[["aviso"]]))
                 list(leer_aviso(local[["aviso"]], local[["aviso"]][["rotulo"]], slug, "servicio_local"))),
    # Grupo de acto administrativo: declara que este archivo y otro son el MISMO
    # acto. Lo consume 33_relaciones.R para no emitir vinculos dentro del grupo
    # y para dirigir a la resolucion toda cita de terceros al acto.
    grupo_acto = grupo_acto_de(slug),
    # El documento completo, si este es una lamina o un extracto y el completo esta aqui.
    completo_en = curado[["alcance_texto"]][["completo"]],
    # Las resoluciones que la cambiaron, si la curaduria las declara.
    modificada_por = I(leer_modificada_por(curado[["modificada_por"]], slug)),
    # De la ficha de Ley Chile, en la primera pagina: desde cuando rige esta version.
    version = fecha_de_ficha(cabecera, "version"),
    promulgada = fecha_de_ficha(cabecera, "promulgacion"),
    publicada = fecha_de_ficha(cabecera, "publicacion"),
    paginas = if (is.null(ficha)) meta$paginas else ficha[["paginas"]],
    # El archivo del repositorio y, si no es el que hay que leer, la direccion del oficial.
    pdf = if (is.null(ficha)) paste0(slug, ".pdf"),
    enlace_oficial = enlace_oficial,
    solo_ficha = ficha[["motivo"]],
    sin_capa_texto = isTRUE(meta$sin_capa_texto),
    # Estado del texto publicado. Gobierna como lo presenta el sitio: solo
    # capa_texto_pdf y ocr_revisado se muestran como cita textual.
    origen_texto = origen_texto,
    fuente_origen_texto = if (!is.null(curado[["fuente_origen_texto"]])) curado[["fuente_origen_texto"]] else NULL,
    notas_ficha = I(if (!is.null(curado[["notas_ficha"]])) unlist(curado[["notas_ficha"]]) else character(0)),
    marca_revisar = I(revisar),
    n_articulos = sum(vapply(arts, function(a) isTRUE(a$es_articulo), logical(1))),
    n_segmentos = length(arts),
    articulos = arts
  )
}

# ---- Corrida ----------------------------------------------------------------
manifiesto <- jsonlite::fromJSON(ruta_salidas("intermedios", "extraccion.json"),
                                 simplifyDataFrame = FALSE)
# Los que solo tienen ficha no pasan por 30 ni por 31: no hay PDF que leer.
solo_ficha <- names(Filter(function(n) !is.null(n[["solo_ficha"]]), CURADURIA))
con_pdf <- intersect(solo_ficha, vapply(manifiesto, function(m) m$slug, character(1)))
if (length(con_pdf) > 0L) {
  stop("Curaduria: de este documento solo va su ficha, y su PDF esta en el repositorio: ",
       paste(con_pdf, collapse = ", "), call. = FALSE)
}
manifiesto <- c(manifiesto, lapply(solo_ficha, function(s)
  list(slug = s, sin_capa_texto = FALSE, origen_texto = "solo_ficha", cabecera = character(0))))
revisar_claves(CURADURIA, vapply(manifiesto, function(m) m$slug, character(1)))
validar_grupos_acto(CURADURIA_GRUPOS,
                    vapply(manifiesto, function(m) m$slug, character(1)))
log_msg(sprintf("Segmentando %d documentos.", length(manifiesto)), origen = ORIGEN)

fs::dir_create(ruta_normas())
normas <- derivar_sustituciones(heredar_anio_del_grupo(unname(lapply(manifiesto, construir_norma))))

# ---- Anclas publicadas ------------------------------------------------------
# Antes de escribir un solo JSON: si una cita ya publicada se fuera a perder, la
# corrida se detiene aqui y no deja nada a medias.
paginas_sitio <- c(
  vapply(normas, function(n) n[["slug"]], character(1)),
  slug_tema(sort(unique(unlist(lapply(normas, function(n) n[["tema"]])))))
)
congeladas <- aplicar_anclas_publicadas(
  normas, paginas_sitio, leer_anclas_publicadas(ruta_datos("anclas_publicadas.json")))
normas <- comprobar_enlaces(congeladas[["normas"]])

# Que norma modifico cada articulo. Va despues de las anclas porque se declara con ellas.
MODIFICACIONES <- leer_modificaciones()
normas <- lapply(normas, con_modificaciones, datos = MODIFICACIONES)
# Y de que norma es cada articulo que una ley transcribe. Usa las modificaciones, que dicen
# si el texto cambio despues.
normas <- atribuir(normas)
log_msg(sprintf("Anclas publicadas: %d de norma, todas conservadas; %d nuevas y %d páginas nuevas.",
                sum(lengths(congeladas[["lista"]][["normas"]])), congeladas[["nuevas"]],
                congeladas[["paginas_nuevas"]]), origen = ORIGEN)

for (n in normas) {
  escribir_atomico(n, ruta_normas(paste0(n$slug, ".json")),
                   function(o, p) jsonlite::write_json(o, p, auto_unbox = TRUE,
                                                       pretty = TRUE, null = "null"))
  log_msg(sprintf("%-46s %-9s %-22s %s  articulos=%-4d segmentos=%-4d temas=%d %s",
                  n$slug, n$tipo, n$origen_texto,
                  if (is.null(n$anio)) "????" else as.character(n$anio),
                  n$n_articulos, n$n_segmentos, length(n$tema),
                  if (length(n$marca_revisar)) paste0(MARCA_REVISAR, " ",
                                                      paste(n$marca_revisar, collapse = ",")) else ""),
          origen = ORIGEN)
}

# La lista crece despues de escribir los JSON, no antes: asi no nombra un articulo
# que una corrida interrumpida no alcanzo a dejar escrito.
if (congeladas[["nuevas"]] + congeladas[["movidas"]] + congeladas[["paginas_nuevas"]] > 0L) {
  escribir_anclas_publicadas(congeladas[["lista"]], ruta_datos("anclas_publicadas.json"))
}

# ---- Catalogo maestro -------------------------------------------------------
catalogo <- unname(lapply(normas, function(n) n[setdiff(names(n), "articulos")]))
orden <- order(match(vapply(catalogo, function(x) x$tipo, character(1)), ORDEN_TIPOS),
               vapply(catalogo, function(x) if (is.null(x$numero)) 0L else as.integer(x$numero), integer(1)),
               vapply(catalogo, function(x) if (is.null(x$anio)) 0L else x$anio, integer(1)))
catalogo <- catalogo[orden]

escribir_atomico(
  list(
    generado_por = "30_procesamiento/32_segmentar_articulos.R",
    n_normas = length(catalogo),
    n_articulos = sum(vapply(catalogo, function(x) x$n_articulos, integer(1))),
    normas = catalogo
  ),
  ruta_datos("catalogo.json"),
  function(o, p) jsonlite::write_json(o, p, auto_unbox = TRUE, pretty = TRUE, null = "null")
)

# ---- Reporte de curacion pendiente -------------------------------------------
# Solo sobre lo que ENTRO o CAMBIO en esta corrida. Repetir en cada corrida las
# marcas de los 25 documentos convierte el reporte en ruido que nadie lee; lo que
# el equipo necesita saber al incorporar una norma es que le falta A ESA.
estado_corpus <- {
  ruta <- ruta_datos("manifiesto_corpus.json")
  if (fs::file_exists(ruta)) {
    m <- jsonlite::fromJSON(ruta, simplifyDataFrame = FALSE)$documentos
    setNames(vapply(m, function(d) d$estado, character(1)),
             vapply(m, function(d) d$slug, character(1)))
  } else character(0)
}
entraron <- Filter(function(n)
  identical(unname(estado_corpus[n$slug]), "nuevo") ||
  identical(unname(estado_corpus[n$slug]), "modificado"), normas)

if (length(entraron) > 0L) {
  cat("\n", strrep("-", 76), "\n", sep = "")
  cat(sprintf("CURACION PENDIENTE — %d documento(s) entraron o cambiaron\n", length(entraron)))
  cat(strrep("-", 76), "\n", sep = "")
  for (n in entraron) {
    pendientes <- character(0)
    if (length(n$marca_revisar) > 0L) {
      pendientes <- c(pendientes, sprintf("metadatos: %s", paste(n$marca_revisar, collapse = ", ")))
    }
    if (length(n$tema) == 0L) pendientes <- c(pendientes, "tema: sin asignar")
    if (identical(n$vigencia$estado, "sin_confirmar")) pendientes <- c(pendientes, "vigencia: sin confirmar")
    cat(sprintf("  %-46s %s\n", n$slug,
                if (length(pendientes) == 0L) "sin pendientes"
                else paste(pendientes, collapse = " | ")))
  }
  cat(sprintf("  Se curan en %s\n",
              fs::path_rel(ruta_insumos("curaduria", "metadatos_curados.json"), here::here())))
  cat(strrep("-", 76), "\n\n", sep = "")
}

por_estado <- table(factor(vapply(normas, function(n) n$vigencia$estado, character(1)),
                           levels = names(ESTADOS_VIGENCIA)))
log_msg(sprintf("Vigencia: %s. Normas con aviso: %d.",
                paste(names(por_estado), por_estado, sep = "=", collapse = ", "),
                sum(vapply(normas, function(n) length(n$avisos) > 0L, logical(1)))),
        origen = ORIGEN)

log_msg(sprintf("Segmentacion terminada: %d normas, %d articulos, %d documentos con marca de revision.",
                length(normas),
                sum(vapply(normas, function(n) n$n_articulos, integer(1))),
                sum(vapply(normas, function(n) length(n$marca_revisar) > 0L, logical(1)))),
        origen = ORIGEN)
