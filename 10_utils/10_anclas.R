# =============================================================================
# 10_anclas.R - identificadores publicados de los articulos, congelados
# -----------------------------------------------------------------------------
# Que protege: una cita copiada fuera del sitio ("<norma>.html#art-1-21") tiene
#   que seguir llevando al mismo articulo, aunque a la norma se le agregue otro o
#   su texto se lea mejor.
# El problema: cuando un numero de articulo se repite dentro de una ley
#   modificatoria, 32_segmentar_articulos.R lo distingue con un sufijo que CUENTA
#   los anteriores. Agregar un solo articulo corre la cuenta y cambia un
#   identificador que alguien ya copio.
# La solucion: 40_salidas/datos/anclas_publicadas.json guarda los identificadores
#   ya publicados, con las primeras letras de su texto. En cada corrida, cada
#   articulo recupera el suyo; solo uno nuevo recibe un identificador nuevo.
# Entrada: los segmentos de una norma (lista con id, base y texto) y su lista de
#   anclas publicadas. Salida: los mismos segmentos con su id definitivo.
# La lista SOLO CRECE. Ningun script borra un ancla: si una desaparece, la corrida
#   se detiene y dice cual.
# Creado: 2027-01-01 (encargo 20270101_sitio_veraz_citas_estables)
# =============================================================================

# Letras y digitos del comienzo del texto que se guardan para reconocer un
# articulo. 160 alcanzan para distinguir dos articulos con el mismo numero sin
# copiar el articulo entero a la lista.
LARGO_INICIO_ANCLA <- 160L

# Distancia maxima (proporcion de letras distintas) para aceptar que un articulo
# cuyo texto cambio sigue siendo el mismo. Medido el 2027-01-01 sobre los numeros
# repetidos del corpus: el mismo articulo con una nota al margen intercalada o con
# trozos quitados queda hasta 0,33; dos articulos distintos parten en 0,57.
DISTANCIA_MAXIMA_ANCLA <- 0.45

# Letras que tiene que traer un comienzo para compararlo con otro que no es identico.
MINIMO_PARA_COMPARAR <- 60L

inicio_ancla <- function(texto) {
  plano <- tolower(stringi::stri_trans_general(texto, "Latin-ASCII"))
  substr(gsub("[^a-z0-9]+", "", plano), 1L, LARGO_INICIO_ANCLA)
}

# Distancia entre dos comienzos, de 0 (iguales) a 1. Busca las primeras 100 letras
# del mas corto DENTRO del otro: asi una nota intercalada no cuenta dos veces (al
# aparecer y al empujar el resto fuera del tramo que se compara). Un texto muy corto
# ("Artículo 1.-") calza dentro de cualquier otro: ese solo se reconoce si es identico.
distancia_inicio <- function(a, b) {
  if (nchar(a) > nchar(b)) { otro <- a; a <- b; b <- otro }
  if (nchar(a) < MINIMO_PARA_COMPARAR) return(if (identical(a, b)) 0 else 1)
  patron <- substr(a, 1L, 100L)
  as.numeric(utils::adist(patron, b, partial = TRUE)) / nchar(patron)
}

# Asigna a cada segmento su identificador definitivo.
#   segs        lista de segmentos; cada uno con `id` (el que propone la
#               segmentacion), `base` (sin sufijo) y `texto`.
#   publicadas  lista de anclas ya publicadas de la norma (`id`, `base`, `inicio`).
# Devuelve list(segs =, perdidas =, nuevas =, movidas =). `movidas` son las anclas de un
# articulo que sigue igual pero que ahora se numera de otra forma.
congelar_anclas <- function(segs, publicadas) {
  bases    <- vapply(segs, function(s) s[["base"]], character(1))
  inicios  <- vapply(segs, function(s) inicio_ancla(s[["texto"]]), character(1))
  p_id     <- vapply(publicadas, function(p) p[["id"]], character(1))
  p_base   <- vapply(publicadas, function(p) p[["base"]], character(1))
  p_inicio <- vapply(publicadas, function(p) p[["inicio"]], character(1))

  asignado <- rep(NA_character_, length(segs))
  usada    <- rep(FALSE, length(publicadas))

  for (b in unique(bases)) {
    i <- which(bases == b)
    j <- which(p_base == b)
    if (length(j) == 0L) next
    # Una sola de cada lado: es la misma, diga lo que diga su texto.
    if (length(i) == 1L && length(j) == 1L) {
      asignado[i] <- p_id[j]; usada[j] <- TRUE
      next
    }
    # Varias: primero las identicas, en orden; despues la mas parecida primero.
    for (k in i) {
      m <- j[!usada[j] & p_inicio[j] == inicios[k]]
      if (length(m) > 0L) { asignado[k] <- p_id[m[1]]; usada[m[1]] <- TRUE }
    }
    repeat {
      ii <- i[is.na(asignado[i])]; jj <- j[!usada[j]]
      if (length(ii) == 0L || length(jj) == 0L) break
      d <- vapply(jj, function(q) vapply(ii, function(k)
        distancia_inicio(inicios[k], p_inicio[q]), numeric(1)), numeric(length(ii)))
      d <- matrix(d, nrow = length(ii))
      mejor <- which(d == min(d), arr.ind = TRUE)[1L, ]
      if (d[mejor[1], mejor[2]] > DISTANCIA_MAXIMA_ANCLA) break
      asignado[ii[mejor[1]]] <- p_id[jj[mejor[2]]]; usada[jj[mejor[2]]] <- TRUE
    }
  }

  # Un articulo que se numera distinto (paso a ser transitorio, por ejemplo) y cuyo
  # comienzo es identico es el mismo: conserva su ancla. Solo si no hay duda, es decir,
  # si ese comienzo es largo y aparece una sola vez de cada lado.
  movidas <- list()
  for (q in which(!usada & nchar(p_inicio) >= MINIMO_PARA_COMPARAR)) {
    k <- which(is.na(asignado) & inicios == p_inicio[q])
    if (length(k) != 1L || sum(p_inicio[!usada] == p_inicio[q]) != 1L) next
    asignado[k] <- p_id[q]; usada[q] <- TRUE
    movidas[[length(movidas) + 1L]] <- list(id = p_id[q], base = bases[k])
  }

  # Lo que queda sin identificador es nuevo. Propone el de la segmentacion y, si
  # ese ya es de otro, busca el siguiente numero libre: nunca reutiliza uno
  # publicado, aunque hoy nadie lo este usando.
  ocupados <- unique(c(p_id, asignado[!is.na(asignado)]))
  for (k in which(is.na(asignado))) {
    propuesto <- segs[[k]][["id"]]
    n <- 2L
    while (propuesto %in% ocupados) {
      propuesto <- paste0(bases[k], "-", n); n <- n + 1L
    }
    asignado[k] <- propuesto
    ocupados <- c(ocupados, propuesto)
  }

  nuevas <- which(!asignado %in% p_id)
  segs <- lapply(seq_along(segs), function(k) {
    segs[[k]][["id"]] <- asignado[k]
    segs[[k]]
  })
  list(segs = segs,
       perdidas = p_id[!usada],
       nuevas = lapply(nuevas, function(k)
         list(id = asignado[k], base = bases[k], inicio = inicios[k])),
       movidas = movidas)
}

# ---- Lista publicada --------------------------------------------------------
# Un ancla por linea: asi el diff de un commit muestra exactamente cuales entraron.
leer_anclas_publicadas <- function(ruta) {
  if (!file.exists(ruta)) {
    stop("Falta la lista de anclas publicadas (", basename(ruta), ").\n",
         "  Sin ella no se puede saber qué identificadores ya están citados fuera del ",
         "sitio.\n  No se crea sola: recupérala del repositorio con\n",
         "    git restore -- 40_salidas/datos/", basename(ruta), call. = FALSE)
  }
  x <- jsonlite::fromJSON(ruta, simplifyVector = FALSE)
  list(paginas = unlist(x[["paginas"]]), normas = x[["normas"]])
}

escribir_anclas_publicadas <- function(lista, ruta) {
  uno <- function(a) as.character(jsonlite::toJSON(a, auto_unbox = TRUE))
  # method = "radix": el orden no depende de la locale de la maquina.
  slugs <- sort(names(lista[["normas"]]), method = "radix")
  bloques <- vapply(slugs, function(s) paste0(
    "    ", uno(s), ": [\n",
    paste0("      ", vapply(lista[["normas"]][[s]], uno, character(1)), collapse = ",\n"),
    "\n    ]"), character(1))
  paginas <- sort(unique(lista[["paginas"]]), method = "radix")
  lineas <- c(
    "{",
    paste0("  \"descripcion\": ", uno(paste(
      "Identificadores ya publicados: páginas y artículos que alguien pudo citar.",
      "La escribe 32_segmentar_articulos.R y solo crece. No se edita ni se borra a mano.")), ","),
    "  \"paginas\": [",
    paste0("    ", vapply(paginas, uno, character(1)), collapse = ",\n"),
    "  ],",
    "  \"normas\": {",
    paste(bloques, collapse = ",\n"),
    "  }",
    "}")
  tmp <- paste0(ruta, ".tmp")
  writeLines(enc2utf8(lineas), tmp, useBytes = TRUE)
  file.rename(tmp, ruta)
  invisible(ruta)
}

# Aplica la lista a todas las normas. Junta TODO lo que falta antes de detenerse:
# una sola corrida tiene que decir todo lo que hay que mirar.
# `normas` es la lista de normas ya segmentadas; `paginas`, las paginas que el
# sitio va a tener. Devuelve las normas con sus anclas y la lista al dia.
aplicar_anclas_publicadas <- function(normas, paginas, lista) {
  slugs <- vapply(normas, function(n) n[["slug"]], character(1))
  reparos <- character(0); entraron <- 0L; movidas <- 0L

  fuera <- setdiff(names(lista[["normas"]]), slugs)
  for (s in fuera) reparos <- c(reparos, sprintf(
    "  %s: la norma completa salió del corpus (%d anclas publicadas)", s,
    length(lista[["normas"]][[s]])))

  for (k in seq_along(normas)) {
    s <- slugs[k]
    previas <- if (is.null(lista[["normas"]][[s]])) list() else lista[["normas"]][[s]]
    r <- congelar_anclas(normas[[k]][["articulos"]], previas)
    if (length(r[["perdidas"]]) > 0L) {
      reparos <- c(reparos, sprintf("  %s: %s", s, paste0("#", r[["perdidas"]], collapse = ", ")))
    }
    normas[[k]][["articulos"]] <- lapply(r[["segs"]], function(a) a[setdiff(names(a), "base")])
    # La base de una movida se actualiza: es con la que hay que buscarla la proxima vez.
    for (m in r[["movidas"]]) {
      q <- which(vapply(previas, function(p) identical(p[["id"]], m[["id"]]), logical(1)))
      previas[[q]][["base"]] <- m[["base"]]
    }
    lista[["normas"]][[s]] <- c(previas, r[["nuevas"]])
    entraron <- entraron + length(r[["nuevas"]])
    movidas <- movidas + length(r[["movidas"]])
  }

  sin_pagina <- setdiff(lista[["paginas"]], paginas)
  if (length(sin_pagina) > 0L) {
    reparos <- c(reparos, paste0("  página que ya no se genera: ", sin_pagina))
  }

  if (length(reparos) > 0L) {
    stop("Hay citas publicadas que dejarían de funcionar:\n",
         paste(reparos, collapse = "\n"),
         "\n  Cada una es un enlace que alguien pudo copiar fuera del sitio. Nada se escribió.\n",
         "  Revisa qué cambió en esa norma (su PDF, su lectura o la segmentación) y haz que el\n",
         "  artículo vuelva a salir. La lista no se corrige borrando la línea. Si el documento se\n",
         "  reemplazó por otro (un escaneo por su versión digital), la dirección antigua tiene que\n",
         "  llevar al artículo nuevo: eso lo construye el encargo que hace el cambio. Si la agregó una\n",
         "  corrida tuya que nunca se publicó, recupera la versión del repositorio:\n",
         "    git restore -- 40_salidas/datos/anclas_publicadas.json", call. = FALSE)
  }

  nuevas_paginas <- setdiff(paginas, lista[["paginas"]])
  lista[["paginas"]] <- c(lista[["paginas"]], nuevas_paginas)
  list(normas = normas, lista = lista, nuevas = entraron, movidas = movidas,
       paginas_nuevas = length(nuevas_paginas))
}
