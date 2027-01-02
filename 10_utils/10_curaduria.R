# =============================================================================
# 10_curaduria.R - reglas de lo que el equipo declara en la curaduria
# -----------------------------------------------------------------------------
# Lee los campos `vigencia`, `alcance_texto` y los avisos de
# 20_insumos/curaduria/metadatos_curados.json y los rechaza si les falta algo. NO
# escribe ese archivo: ningun script lo hace.
# Lo usa 32_segmentar_articulos.R y lo prueba tests/probar_curaduria.R.
# Creado: 2027-01-01 (encargo 20270101_sitio_veraz_citas_estables)
# =============================================================================

# Un campo de la curaduria que tiene que traer texto. Nombra la norma y el campo: lo
# va a leer la persona que acaba de editar el archivo.
exigir_texto <- function(x, donde, reparo) {
  if (!is.character(x) || length(x) != 1L || is.na(x) || !nzchar(trimws(x))) {
    stop(sprintf("Curaduria, '%s': %s. Es obligatorio.", donde, reparo), call. = FALSE)
  }
  invisible(x)
}

# Un campo que tiene que venir entre llaves: con texto suelto en su lugar, R se
# detendria mas adelante con un mensaje que no nombra la norma.
exigir_objeto <- function(x, donde, campo) {
  if (!is.list(x) || is.null(names(x))) {
    stop(sprintf("Curaduria, '%s': %s va entre llaves { }, con sus campos adentro.", donde, campo),
         call. = FALSE)
  }
  invisible(x)
}

# Lo que puede declararse de una norma. Cada valor puede traer ademas su `fuente_*`.
CLAVES_CURADURIA <- c("origen_texto", "paginas_de_resolucion", "anio", "anios_alternativos", "titulo", "tipo",
                      "nombre", "emisor", "vigencia", "aviso_documento", "modificada_por", "alcance_texto",
                      "enlace_oficial", "solo_ficha", "seleccion", "servicio_local", "avisos_articulos", "notas_ficha")

# Un nombre mal escrito no produce ningun error por si solo: el dato se ignora, y un
# «sin efecto» declarado para una norma que no existe no se publica nunca.
revisar_claves <- function(curadas, slugs) {
  fuera <- setdiff(names(curadas), slugs)
  if (length(fuera) > 0L) {
    stop(sprintf("Curaduria: no hay ninguna norma que se llame '%s'. Se escribe igual que el archivo PDF, sin la extension.",
                 paste(fuera, collapse = "', '")), call. = FALSE)
  }
  for (s in names(curadas)) {
    sobra <- setdiff(names(curadas[[s]]), c(CLAVES_CURADURIA, paste0("fuente_", CLAVES_CURADURIA)))
    if (length(sobra) > 0L) {
      stop(sprintf("Curaduria, '%s': no se reconoce el campo '%s'. Los que hay son %s.", s,
                   paste(sobra, collapse = "', '"), paste(CLAVES_CURADURIA, collapse = ", ")),
           call. = FALSE)
    }
  }
  invisible(curadas)
}

# ---- Vigencia y avisos -------------------------------------------------------
# Los estados y lo que exige cada uno estan en ESTADOS_VIGENCIA (10_configuracion.R).
#
# Un aviso es lo que lee la persona. Trae siempre cuatro cosas: un rotulo de dos o
# tres palabras, el texto completo (arriba de la pagina de la norma), el texto corto
# (en los resultados del buscador) y de donde consta. Cuando su texto nombra a otra norma
# del sitio, `enlaza` dice a cual, y ese nombre se vuelve un enlace. Hay tres clases:
#   vigencia        la norma dejo de regir, fue sustituida o quedo anterior a una ley.
#   alcance_texto   el documento cargado no es la norma completa (un extracto, una
#                   lamina). No dice nada sobre si rige. Si la completa esta en el sitio,
#                   `completo` la nombra y las citas van a ella.
#   aviso_documento la norma rige, y antes de leerla hay que saber algo: que todavia corre
#                   un plazo, que cambio despues, que nombra algo que ya no existe.
leer_fuentes <- function(fuentes, donde, campo) {
  if (length(fuentes) == 0L) {
    stop(sprintf("Curaduria, '%s': el aviso de `%s` no trae `fuentes`. Es obligatorio.",
                 donde, campo), call. = FALSE)
  }
  lapply(fuentes, function(f) {
    exigir_objeto(f, donde, sprintf("cada una de las `fuentes` del aviso de `%s`", campo))
    exigir_texto(f[["texto"]], donde, sprintf("una fuente del aviso de `%s` no trae `texto`", campo))
    f[intersect(c("texto", "url"), names(f))]
  })
}

# Las normas del sitio que el texto de un aviso nombra. Que existan y que el texto las
# nombre de verdad lo comprueba comprobar_enlaces(), cuando ya estan todas leidas.
leer_enlaza <- function(a) if (is.null(a[["enlaza"]])) NULL else list(enlaza = I(unlist(a[["enlaza"]])))

leer_aviso <- function(a, rotulo, donde, campo) {
  exigir_texto(rotulo, donde, sprintf("`%s` sin `rotulo`", campo))
  if (!is.null(a)) exigir_objeto(a, donde, sprintf("el aviso de `%s`", campo))
  for (k in c("texto", "corto")) {
    exigir_texto(a[[k]], donde, sprintf("el aviso de `%s` no trae `%s`", campo, k))
  }
  c(list(clase = campo, rotulo = rotulo, texto = a[["texto"]], corto = a[["corto"]],
       # Lo que va antes de las fuentes. Casi siempre es «Consta en».
       antes_de_fuentes = if (is.null(a[["antes_de_fuentes"]])) "Consta en:" else a[["antes_de_fuentes"]],
       fuentes = leer_fuentes(a[["fuentes"]], donde, campo)), leer_enlaza(a))
}

vigencia_de <- function(donde, v) {
  if (is.null(v)) return(list(estado = "sin_confirmar",
                              rotulo = ESTADOS_VIGENCIA[["sin_confirmar"]]))
  exigir_objeto(v, donde, "`vigencia`")
  estado <- v[["estado"]]
  if (is.null(estado) || !estado %in% setdiff(names(ESTADOS_VIGENCIA), "sin_confirmar")) {
    stop(sprintf("Curaduria, '%s': vigencia.estado '%s' fuera del dominio (%s).", donde,
                 if (is.null(estado)) "NULL" else estado,
                 paste(setdiff(names(ESTADOS_VIGENCIA), "sin_confirmar"), collapse = ", ")),
         call. = FALSE)
  }
  # Sin procedencia, decir que una norma rige o que dejo de regir es una afirmacion
  # juridica sin respaldo. En los demas estados la fuente la exige su aviso.
  if (estado %in% c("vigente", "sustituido")) {
    exigir_texto(v[["fuente"]], donde, sprintf("vigencia '%s' sin `fuente`", estado))
  }
  if (identical(estado, "sustituido")) {
    exigir_texto(v[["sustituido_por"]], donde, "vigencia 'sustituido' sin `sustituido_por`")
  }
  v[["rotulo"]] <- if (identical(estado, "anterior")) {
    exigir_texto(v[["rotulo"]], donde, "vigencia 'anterior' sin `rotulo`")
  } else ESTADOS_VIGENCIA[[estado]]
  v
}

avisos_de <- function(donde, vigencia, alcance, documento = NULL) {
  c(
    list(),
    if (vigencia[["estado"]] %in% ESTADOS_CON_AVISO)
      list(leer_aviso(vigencia[["aviso"]], vigencia[["rotulo"]], donde, "vigencia")),
    if (!is.null(alcance)) {
      exigir_objeto(alcance, donde, "`alcance_texto`")
      list(leer_aviso(alcance, alcance[["rotulo"]], donde, "alcance_texto"))
    },
    if (!is.null(documento)) {
      exigir_objeto(documento, donde, "`aviso_documento`")
      list(leer_aviso(documento, documento[["rotulo"]], donde, "aviso_documento"))
    }
  )
}

# ---- Avisos de un articulo ----------------------------------------------------
# Ley Chile publica a veces un texto que todavia no se exige, o que dejo de regir en una
# fecha que el mismo decreto fijaba. La curaduria lo declara por articulo, con su rotulo,
# su texto y de donde consta, y la pagina lo muestra antes del texto.
avisar_articulos <- function(arts, declarados, donde) {
  if (is.null(declarados)) return(arts)
  exigir_objeto(declarados, donde, "`avisos_articulos`")
  ids <- vapply(arts, function(a) a[["id"]], character(1))
  for (k in names(declarados)) {
    i <- which(ids == k)
    if (length(i) != 1L) {
      stop(sprintf("Curaduria, '%s': `avisos_articulos` nombra `%s`, que no está en la norma.", donde, k), call. = FALSE)
    }
    a <- exigir_objeto(declarados[[k]], donde, sprintf("el aviso de `%s`", k))
    for (campo in c("rotulo", "texto")) exigir_texto(a[[campo]], donde, sprintf("el aviso de `%s` no trae `%s`", k, campo))
    arts[[i]][["aviso"]] <- c(list(rotulo = a[["rotulo"]], texto = a[["texto"]],
                                   fuentes = leer_fuentes(a[["fuentes"]], donde, k)), leer_enlaza(a))
  }
  arts
}

# ---- Lo que orienta y no obliga -----------------------------------------------
# Una orientacion se publica junto a las leyes, asi que la pagina dice siempre quien la
# escribio y que no es una norma. Ninguna de las dos cosas puede faltar, y una norma no
# puede llevar ese rotulo.
exigir_que_orienta <- function(donde, tipo, vigencia, emisor, fuente_emisor) {
  orienta <- tipo %in% TIPOS_QUE_ORIENTAN
  if (orienta != identical(vigencia[["estado"]], "no_es_norma")) {
    stop(sprintf("Curaduria, '%s': es de tipo «%s» y su vigencia.estado es '%s'. Lleva 'no_es_norma' todo lo que orienta, y nada más.",
                 donde, TIPOS_NORMA[[tipo]], vigencia[["estado"]]), call. = FALSE)
  }
  if (orienta || !is.null(emisor)) {
    exigir_texto(emisor, donde, "falta `emisor`, quién lo publica")
    exigir_texto(fuente_emisor, donde, "`emisor` sin `fuente_emisor`")
  }
  invisible(TRUE)
}

# ---- Una resolucion que modifica a otra -----------------------------------------
# De las leyes lo dice Ley Chile (10_utils/10_ley_chile.R). De una resolucion de la
# Superintendencia no lo dice nadie mas que la que la cambio, asi que lo declara la
# curaduria en la modificada: quien la cambio, que le hizo y donde consta. 33 lo vuelve una
# relacion en las dos direcciones.
leer_modificada_por <- function(declarados, donde) lapply(declarados, function(m) {
  exigir_objeto(m, donde, "cada una de `modificada_por`")
  for (k in c("norma", "cambio", "fuente")) exigir_texto(m[[k]], donde, sprintf("una de `modificada_por` no trae `%s`", k))
  m[c("norma", "cambio", "fuente")]
})

# ---- Un documento que solo tiene su ficha --------------------------------------
# Hay quien no deja reproducir un documento sin su permiso escrito. De ese se publica la
# ficha: qué es, quién lo publica, dónde se lee y en qué página trata cada cosa. Ni su PDF
# ni su texto entran al repositorio.
leer_enlace_oficial <- function(url, donde) {
  if (is.null(url)) return(NULL)
  if (!is.character(url) || length(url) != 1L || !grepl("^https://[^ ]+$", url))
    stop(sprintf("Curaduria, '%s': `enlace_oficial` tiene que ser una direccion que empiece con https://.", donde), call. = FALSE)
  url
}
leer_solo_ficha <- function(f, enlace, donde) {
  exigir_objeto(f, donde, "`solo_ficha`")
  exigir_texto(f[["motivo"]], donde, "`solo_ficha` no trae `motivo`")
  exigir_texto(enlace, donde, "`solo_ficha` sin `enlace_oficial`")
  if (!is.numeric(f[["paginas"]]) || length(f[["indice"]]) == 0L)
    stop(sprintf("Curaduria, '%s': `solo_ficha` lleva `paginas` e `indice`.", donde), call. = FALSE)
  lineas <- vapply(f[["indice"]], function(x) {
    exigir_texto(x[["titulo"]], donde, "una línea de `indice` no trae `titulo`")
    sprintf("%s, página %d", x[["titulo"]], as.integer(x[["pagina"]]))
  }, character(1))
  list(motivo = f[["motivo"]], paginas = as.integer(f[["paginas"]]), texto = paste(lineas, collapse = "\n\n"))
}

# ---- Enlaces de los avisos ----------------------------------------------------
# Un aviso que lleva a otra parte del sitio tiene que llegar: la norma que dice enlazar
# existe y el texto la nombra, y la direccion de una fuente del propio sitio
# («norma.html» o «norma.html#articulo») tiene su pagina y su articulo.
comprobar_enlaces <- function(normas) {
  ids <- lapply(normas, function(n) vapply(n[["articulos"]], function(a) a[["id"]], character(1)))
  names(ids) <- vapply(normas, function(n) n[["slug"]], character(1))
  for (n in normas) {
    if (!is.null(n[["completo_en"]]) && !n[["completo_en"]] %in% setdiff(names(ids), n[["slug"]])) {
      stop(sprintf("Curaduria, '%s': `alcance_texto.completo` nombra a '%s', que no es otra norma del sitio.",
                   n[["slug"]], n[["completo_en"]]), call. = FALSE)
    }
    for (m in n[["modificada_por"]]) if (!m[["norma"]] %in% setdiff(names(ids), n[["slug"]])) {
      stop(sprintf("Curaduria, '%s': `modificada_por` nombra a '%s', que no es otra norma del sitio.",
                   n[["slug"]], m[["norma"]]), call. = FALSE)
    }
    de_articulo <- Filter(Negate(is.null), lapply(n[["articulos"]], function(a) a[["aviso"]]))
    for (a in c(n[["avisos"]], de_articulo)) {
      for (destino in a[["enlaza"]]) {
        if (!destino %in% names(ids) || identical(destino, n[["slug"]])) {
          stop(sprintf("Curaduria, '%s': el aviso «%s» enlaza a '%s', que no es otra norma del sitio.",
                       n[["slug"]], a[["rotulo"]], destino), call. = FALSE)
        }
        nombre <- nombre_del_acto(nombre_corto(normas[[match(destino, names(ids))]]))
        if (!grepl(nombre, a[["texto"]], fixed = TRUE)) {
          stop(sprintf("Curaduria, '%s': el aviso «%s» enlaza a '%s' y su texto no nombra a «%s».",
                       n[["slug"]], a[["rotulo"]], destino, nombre), call. = FALSE)
        }
      }
      for (url in unlist(lapply(a[["fuentes"]], function(f) f[["url"]]))) {
        if (grepl("^https?://", url)) next
        m <- regmatches(url, regexec("^([a-z0-9_]+)[.]html(?:#(.+))?$", url, perl = TRUE))[[1]]
        if (length(m) == 0L || !m[2] %in% names(ids) || (nzchar(m[3]) && !m[3] %in% ids[[m[2]]])) {
          stop(sprintf("Curaduria, '%s': una fuente del aviso «%s» lleva a '%s', que no está en el sitio.",
                       n[["slug"]], a[["rotulo"]], url), call. = FALSE)
        }
      }
    }
  }
  invisible(normas)
}

# ---- Seleccion de articulos --------------------------------------------------
# De una norma muy larga se publican solo los articulos que sirven aqui. La curaduria dice
# cuales, por su identificador, y el sitio lo avisa arriba de la pagina con las dos
# cifras, que se cuentan en cada corrida: {n} los publicados y {total} los que rigen.
#
# Un articulo derogado es el que no dice otra cosa: «Artículo 40.- DEROGADO», a veces con
# el titulo que tenia. «... Inciso Suprimido», al final de uno largo, no lo es.
derogado <- function(texto) grepl(
  "(?i)^[^\n]{0,110}?[.:\u00b0\u00ba][ \t\n.\u2013\u2014-]*(?:derogad|suprimid)[oa][ \t.\u2013\u2014-]*(?:\n|$)",
  texto, perl = TRUE)

aplicar_seleccion <- function(arts, seleccion, donde) {
  if (is.null(seleccion)) return(list(articulos = arts, aviso = NULL))
  exigir_objeto(seleccion, donde, "`seleccion`")
  quiere <- unlist(seleccion[["articulos"]])
  ids <- vapply(arts, function(a) a[["id"]], character(1))
  rige <- vapply(arts, function(a) isTRUE(a[["es_articulo"]]) && !derogado(a[["texto"]]), logical(1))
  malos <- setdiff(quiere, ids[rige])
  if (length(quiere) == 0L || anyDuplicated(quiere) > 0L || length(malos) > 0L) {
    stop(sprintf("Curaduria, '%s': `seleccion` está vacía, repite un artículo o nombra uno que no está o está derogado: %s.",
                 donde, paste(c(malos, quiere[duplicated(quiere)]), collapse = ", ")), call. = FALSE)
  }
  poner <- function(x) gsub("{total}", sum(rige), gsub("{n}", length(quiere), x, fixed = TRUE), fixed = TRUE)
  seleccion[["texto"]] <- poner(exigir_texto(seleccion[["texto"]], donde, "`seleccion` sin `texto`"))
  seleccion[["corto"]] <- poner(exigir_texto(seleccion[["corto"]], donde, "`seleccion` sin `corto`"))
  list(articulos = arts[ids %in% quiere],
       aviso = leer_aviso(seleccion, "Selección de artículos", donde, "seleccion"))
}

# ---- Textos que rigen solo en los Servicios Locales --------------------------
# La curaduria declara que articulos cambian y de donde consta; el texto sale del PDF de
# 20_insumos/normativa_servicio_local/ y nunca se escribe a mano. `arts` es el articulado
# general y `suyos`, el de ese otro PDF, los dos como los entrega la segmentacion.
# Un articulo que solo existe ahi entra detras del que lo antecede, con `solo = TRUE`.
plano <- function(x) gsub("[^a-z0-9]", "", tolower(stringi::stri_trans_general(x, "Latin-ASCII")))

agregar_servicio_local <- function(arts, suyos, declarados, donde) {
  base_de <- function(s) vapply(s, function(a) a[["base"]], character(1))
  for (k in names(declarados)) {
    i <- which(base_de(suyos) == k)
    if (length(i) != 1L) {
      stop(sprintf("Curaduria, '%s': `servicio_local` nombra `%s`, que no está una sola vez en el PDF de los Servicios Locales.",
                   donde, k), call. = FALSE)
    }
    fuentes <- leer_fuentes(declarados[[k]][["fuentes"]], donde, "servicio_local")
    j <- which(base_de(arts) == k)
    if (length(j) == 1L) {
      if (identical(plano(arts[[j]][["texto"]]), plano(suyos[[i]][["texto"]]))) {
        stop(sprintf("Curaduria, '%s': `servicio_local` declara `%s`, pero los dos textos dicen lo mismo.",
                     donde, k), call. = FALSE)
      }
      incluye <- declarados[[k]][["incluye"]]   # la ley posterior al traspaso que también lo cambió
      arts[[j]][["servicio_local"]] <- c(list(solo = FALSE, texto = suyos[[i]][["texto"]], fuentes = fuentes),
                                         if (!is.null(incluye)) list(incluye = incluye))
    } else {
      nuevo <- suyos[[i]]
      nuevo[["servicio_local"]] <- list(solo = TRUE, fuentes = fuentes)
      arts <- append(arts, list(nuevo), after = match(base_de(suyos)[i - 1L], base_de(arts)))
    }
  }
  arts
}

# La vigencia de un acto que vive en dos archivos se declara en el GRUPO, una sola
# vez, y la heredan sus miembros: si cada archivo declarara la suya, uno podria decir
# que rige y el otro que no.
vigencia_curada <- function(slug, curado, grupos) {
  g <- Filter(function(g) slug %in% unlist(g[["miembros"]]), grupos)
  if (length(g) == 0L) return(curado[["vigencia"]])
  if (!is.null(curado[["vigencia"]])) {
    stop(sprintf("Curaduria, '%s': pertenece al grupo '%s', asi que su `vigencia` se declara en el grupo y no en la norma.",
                 slug, names(g)[1]), call. = FALSE)
  }
  g[[1]][["vigencia"]]
}

# El cuerpo de un acto que no trae fecha legible toma el anio de su resolucion: son
# el mismo acto. Sin esto el sitio decia "sin anio determinado" junto a una norma que
# el propio sitio fecha en la pagina de al lado.
heredar_anio_del_grupo <- function(normas) {
  slugs <- vapply(normas, function(n) n[["slug"]], character(1))
  lapply(normas, function(n) {
    if (is.null(n[["grupo_acto"]]) || !is.null(n[["anio"]])) return(n)
    resolucion <- normas[[match(n[["grupo_acto"]][["resolucion"]], slugs)]]
    if (is.null(resolucion[["anio"]])) return(n)
    n[["anio"]] <- resolucion[["anio"]]
    n[["fuente_anio"]] <- "es el año de la resolución que lo aprueba, del mismo acto administrativo"
    n[["marca_revisar"]] <- I(setdiff(n[["marca_revisar"]], "anio"))
    n
  })
}
