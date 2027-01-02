# =============================================================================
# medir_interfaz.R - comprueba en un navegador que el sitio se ve como manda la guia
# de estilo grafico del Area y que el buscador dice lo que tiene que decir.
# -----------------------------------------------------------------------------
# SOLO LECTURA: sirve el sitio YA construido en un puerto local, lo abre en Chrome
# sin ventana y mide. No regenera nada ni escribe en el repositorio.
#
# Que mide, y por que en un navegador: una hoja de estilo puede estar bien escrita y
# verse mal, porque el equipo de quien mira pone lo suyo (en modo oscuro, los filtros
# de la primera maqueta salieron negros). Por eso cada pagina se mide con el equipo en
# modo claro y en modo oscuro, en pantalla ancha y de telefono.
#
# Uso, desde la raiz del repositorio:
#   Rscript tests/medir_interfaz.R
#   Rscript tests/medir_interfaz.R --sitio <ruta>   (control positivo: una copia rota)
#   Rscript tests/medir_interfaz.R --fotos <dir>    (deja ademas una imagen por pagina)
# Termina con codigo 1 si algo no se cumple.
# =============================================================================

source(here::here("10_utils", "10_utils.R"))
instalar_si_falta(c("jsonlite", "here", "fs", "stringi", "servr", "chromote"))
source(here::here("10_utils", "10_configuracion.R"))

args <- commandArgs(trailingOnly = TRUE)
valor_arg <- function(nombre, defecto) {
  i <- match(nombre, args)
  if (is.na(i) || i >= length(args)) defecto else args[[i + 1L]]
}
absoluta <- function(p) if (fs::is_absolute_path(p)) p else here::here(p)
SITIO <- absoluta(valor_arg("--sitio", "40_salidas/sitio"))
FOTOS <- valor_arg("--fotos", NA_character_)
stopifnot(fs::file_exists(fs::path(SITIO, "pagefind", "pagefind.js")))
if (!is.na(FOTOS)) fs::dir_create(FOTOS)

fallas <- 0L
comprobar <- function(caso, reparos) {
  bien <- length(reparos) == 0L
  cat(sprintf("  %-5s %s\n", if (bien) "PASA" else "FALLA", caso))
  if (!bien) {
    cat(paste0("          ", utils::head(unique(reparos), 8L), "\n"), sep = "")
    fallas <<- fallas + 1L
  }
}
cuando <- function(mal, texto) if (isTRUE(mal)) texto else character(0)

# ---- Lo que manda la guia ----------------------------------------------------
TAMANOS <- c(25, 22, 16, 15, 14)
variables <- readLines(fs::path(SITIO, "variables_color.css"), warn = FALSE)
hex <- toupper(unlist(regmatches(variables, gregexpr("#[0-9A-Fa-f]{6}", variables))))
COLORES <- vapply(unique(hex), function(h) paste0("rgb(", paste(grDevices::col2rgb(h), collapse = ", "), ")"),
                  character(1))
FONDOS <- vapply(c("#FFFFFF", "#FAF6EE"), function(h)
  paste0("rgb(", paste(grDevices::col2rgb(h), collapse = ", "), ")"), character(1))

# ---- Paginas: una de cada clase ------------------------------------------------
normas <- lapply(sort(list.files(ruta_normas(), "[.]json$", full.names = TRUE)),
                 jsonlite::fromJSON, simplifyVector = FALSE)
campo <- function(f) vapply(normas, f, character(1))
slugs <- campo(function(n) n[["slug"]])
una <- function(cond) slugs[which(vapply(normas, cond, logical(1)))[1]]
# Con la norma completa: mas abajo se busca en ella una palabra que tiene que estar.
con_articulos <- una(function(n) n[["n_articulos"]] > 20L && !identical(n[["tipo"]], "codigo"))
PAGINAS <- c("portada" = "index", "por tipo" = "indice-tipo", "temas" = "indice-tema",
             "por año" = "indice-anio", "acerca" = "acerca",
             "un tema" = slug_tema(sort(unlist(lapply(normas, function(n) n[["tema"]])))[1]),
             "una norma con articulado" = con_articulos,
             "un código, con una selección" = una(function(n) identical(n[["tipo"]], "codigo")),
             "una transcripción sin revisar con aviso" = una(function(n)
               identical(n[["origen_texto"]], "ocr_pendiente_revision") && length(n[["avisos"]]) > 0L),
             "una norma con dos textos" = una(function(n) any(vapply(n[["articulos"]], function(a)
               isFALSE(a[["servicio_local"]][["solo"]]), logical(1)))),
             "una ley que transcribe a otra" = una(function(n) any(vapply(n[["articulos"]], function(a)
               !is.null(a[["ajeno"]]), logical(1)))),
             "una que orienta" = una(function(n) identical(n[["tipo"]], "orientacion")),
             "una de la que solo está la ficha" = una(function(n) !is.null(n[["solo_ficha"]])),
             "una transcripción con un aviso en una página" = una(function(n)
               identical(n[["origen_texto"]], "ocr_pendiente_revision") &&
                 any(vapply(n[["articulos"]], function(a) !is.null(a[["aviso"]]), logical(1)))),
             "una leída por secciones, con una parte escaneada" = una(function(n)
               any(vapply(n[["articulos"]], function(a) isTRUE(a[["transcrita"]]), logical(1)))),
             "una norma sustituida" = una(function(n) identical(n[["vigencia"]][["estado"]], "sustituido")),
             "una pieza firmada" = sub("[.]html$", "", list.files(SITIO, "^pieza-.*[.]html$")[1]))
# El corpus cambia: si un dia no hay una de estas clases, se dice y se mide el resto.
if (anyNA(PAGINAS)) cat("No hay, y no se mide: ", paste(names(PAGINAS)[is.na(PAGINAS)], collapse = ", "), "\n", sep = "")
PAGINAS <- unique(unname(PAGINAS[!is.na(PAGINAS)]))

# ---- Navegador ------------------------------------------------------------------
options(chromote.timeout = 60)
# --no-sandbox solo cuando quien corre es el administrador (un contenedor): Chrome no
# parte de otra forma.
if (identical(unname(Sys.info()[["effective_user"]]), "root"))
  chromote::set_chrome_args(c(chromote::default_chrome_args(), "--no-sandbox"))
source(here::here("tests", "servidor_local.R"))
servidor <- levantar_servidor(SITIO)
b <- chromote::ChromoteSession$new(width = 1280, height = 900)

js <- function(codigo) {
  r <- b$Runtime$evaluate(codigo, returnByValue = TRUE, awaitPromise = TRUE)
  if (!is.null(r$exceptionDetails)) stop("el navegador no pudo evaluar: ", substr(codigo, 1, 80), "\n  ",
                                         r$exceptionDetails$exception$description)
  r$result$value
}
esperar_a <- function(condicion, que, segundos = 20) {
  fin <- Sys.time() + segundos
  while (!isTRUE(js(condicion))) {
    if (Sys.time() > fin) stop("se esperó ", segundos, " segundos y no pasó: ", que)
    Sys.sleep(0.1)
  }
}
pantalla <- function(ancho, esquema) {
  b$Emulation$setDeviceMetricsOverride(width = ancho, height = 900, deviceScaleFactor = 1, mobile = FALSE)
  b$Emulation$setEmulatedMedia(features = list(list(name = "prefers-color-scheme", value = esquema)))
}
abrir <- function(pagina) {
  # Pasa por una pagina en blanco: ir a la misma pagina con otra ancla no la recarga.
  b$Page$navigate("about:blank")
  js("window.__vieja = true")
  b$Page$navigate(paste0(servidor$base, pagina))
  esperar_a("!window.__vieja && document.readyState === 'complete'", paste("cargar", pagina))
}
buscar <- function(consulta) {
  js(sprintf("(() => { const c = document.getElementById('buscador-entrada'); c.value = %s; c.dispatchEvent(new Event('input')); })()",
             jsonlite::toJSON(consulta, auto_unbox = TRUE)))
  # Espera a que pase el retardo de escritura y la busqueda termine.
  Sys.sleep(0.5)
  esperar_a("/^(\\d+ (norma|resultado)s?|No se encontró)/.test(document.getElementById('buscador-estado').textContent)",
            paste("buscar", consulta))
  esperar_a("/^No se/.test(document.getElementById('buscador-estado').textContent) || document.querySelectorAll('.resultado').length > 0",
            paste("mostrar resultados de", consulta))
}
filtrar <- function(filtro, valor) {
  antes <- js("document.getElementById('buscador-estado').textContent")
  js(sprintf("(() => { const s = document.getElementById('filtro-%s'); s.value = %s; if (s.value !== %s) throw new Error('esa opción no existe'); document.getElementById('buscador-estado').textContent = ''; s.dispatchEvent(new Event('change')); })()",
             filtro, jsonlite::toJSON(valor, auto_unbox = TRUE), jsonlite::toJSON(valor, auto_unbox = TRUE)))
  esperar_a("/^(\\d+ (norma|resultado)s?|No se encontró)/.test(document.getElementById('buscador-estado').textContent)",
            paste("filtrar por", valor))
  esperar_a("/^No se/.test(document.getElementById('buscador-estado').textContent) || document.querySelectorAll('.resultado').length > 0",
            "mostrar lo filtrado")
}
# Cambia lo que responde la red a cada pedido de resultados. Pagefind los pide desde un
# hilo aparte, al que la pagina no llega: al quitarlo, los pide desde la pagina.
red <- function(respuesta) js(sprintf(
  "(() => { window.Worker = undefined; const f = window.fetch; window.fetch = (...a) => /fragment/.test(String(a[0]?.url ?? a[0])) ? %s : f(...a); })()",
  respuesta))
foto <- function(nombre) if (!is.na(FOTOS)) {
  r <- b$Page$captureScreenshot(format = "png")
  writeBin(jsonlite::base64_dec(r$data), fs::path(FOTOS, paste0(nombre, ".png")))
}

# ---- Lo que se mira en cada pagina ------------------------------------------------
# Recorre cada elemento visible que tiene texto propio y devuelve lo que se aparta.
# LITERAL son los lugares con texto que no escribe el sitio sino el documento o la
# curaduria: ahi no se corrige la redaccion.
MIRAR <- "
((TAMANOS, COLORES, FONDOS) => {
  const LITERAL = '.articulo, .pieza, .transcripcion, .extracto, .norma-titulo, .ficha-norma, .resultado-extracto, .resultado-lugar, .leer-contexto, .titulo-articulo, #TOC, script, style, select';
  const r = { tamano: [], letra: [], color: [], fondo: [], contraste: [], texto: [], fuera: [] };
  const rgb = (c) => c.match(/[\\d.]+/g).map(Number);
  const luz = (c) => { const [x, y, z] = rgb(c).map((v) => { v /= 255; return v <= .03928 ? v / 12.92 : ((v + .055) / 1.055) ** 2.4; }); return .2126 * x + .7152 * y + .0722 * z; };
  const fondoDe = (e) => { for (; e; e = e.parentElement) { const f = getComputedStyle(e).backgroundColor; if (rgb(f)[3] !== 0) return f; } return 'rgb(255, 255, 255)'; };
  const nombre = (e) => e.tagName.toLowerCase() + (e.className && typeof e.className === 'string' ? '.' + e.className.trim().split(/\\s+/).join('.') : '') + ': ' + (e.value || e.textContent).trim().slice(0, 50);
  for (const e of document.body.querySelectorAll('*')) {
    if (!e.checkVisibility() || e.closest('script, style, svg, .anchorjs-link')) continue;
    const propio = [...e.childNodes].some((n) => n.nodeType === 3 && n.data.trim()) || e.matches('input, select');
    const s = getComputedStyle(e), f = fondoDe(e);
    if (!FONDOS.includes(f)) r.fondo.push(f + ' en ' + nombre(e));
    const caja = e.getBoundingClientRect();
    if (caja.width > 0 && (caja.right > innerWidth + 1 || caja.left < -1)) r.fuera.push(nombre(e));
    if (!propio) continue;
    if (!TAMANOS.includes(parseFloat(s.fontSize))) r.tamano.push(s.fontSize + ' en ' + nombre(e));
    if (!/^system-ui/.test(s.fontFamily)) r.letra.push(s.fontFamily + ' en ' + nombre(e));
    if (!COLORES.includes(s.color)) r.color.push(s.color + ' en ' + nombre(e));
    const [a, b] = [luz(s.color), luz(f)].sort((x, y) => y - x);
    if ((a + .05) / (b + .05) < 4.5) r.contraste.push(((a + .05) / (b + .05)).toFixed(2) + ' en ' + nombre(e));
    if (!e.closest(LITERAL)) {
      const t = e.textContent.replace(/«[^»]*»/g, '');   // lo que va entre comillas es cita
      if (/[·—]/.test(t)) r.texto.push('punto medio o raya en ' + nombre(e));
      if (/: [a-záéíóúñ]/.test(t)) r.texto.push('minúscula después de dos puntos en ' + nombre(e));
      if (/\\bN[°º]/.test(t)) r.texto.push('abreviatura N° en ' + nombre(e));
    }
  }
  if (/[·–—]/.test(document.title)) r.texto.push('raya o punto medio en el título de la pestaña: ' + document.title);
  if (document.documentElement.scrollWidth > innerWidth) r.fuera.push('la página se desplaza hacia el lado');
  return JSON.stringify(r);
})(%s, %s, %s)"
arreglo <- function(x) as.character(jsonlite::toJSON(unname(x)))
mirar <- function() jsonlite::fromJSON(js(sprintf(MIRAR, arreglo(TAMANOS), arreglo(COLORES), arreglo(FONDOS))))
ROTULOS <- c(tamano = "solo los cinco tamaños de letra de la guía", letra = "una sola familia de letra",
             color = "solo los colores de la guía", fondo = "todo sobre blanco o crema, también en modo oscuro",
             contraste = "contraste de 4,5 o más en todo texto",
             texto = "sin punto medio, raya ni abreviaturas, y con mayúscula después de dos puntos",
             fuera = "nada se sale de la pantalla")

tryCatch({

cat("Aspecto (", length(PAGINAS), " páginas y los resultados, en modo claro y oscuro, a 1280 y 390 px)\n", sep = "")
visto <- lapply(ROTULOS, function(x) character(0))
for (esquema in c("light", "dark")) for (ancho in c(1280, 390)) {
  pantalla(ancho, esquema)
  for (p in c(PAGINAS, "resultados")) {
    if (p == "resultados") { abrir("index.html"); buscar("reglamento interno") } else abrir(paste0(p, ".html"))
    # La ficha va plegada: se mide abierta, que es como la lee quien la necesita.
    js("document.querySelectorAll('details').forEach((d) => { d.open = true; })")
    m <- mirar()
    for (k in names(ROTULOS)) if (length(m[[k]]) > 0L)
      visto[[k]] <- c(visto[[k]], paste0(p, " (", esquema, ", ", ancho, "): ", m[[k]]))
    foto(paste(p, esquema, ancho, sep = "_"))
  }
}
for (k in names(ROTULOS)) comprobar(ROTULOS[[k]], visto[[k]])

plantillas <- here::here("30_procesamiento", "34_plantillas_sitio", c("estilo.css", "busqueda.html", "cabecera.html"))
comprobar("ningún color escrito fuera de variables_color.css", unlist(lapply(plantillas, function(f) {
  x <- grep("#([0-9a-f]{3}|[0-9a-f]{6}|[0-9a-f]{8})\\b|rgba?\\(", readLines(f, warn = FALSE), ignore.case = TRUE, value = TRUE, perl = TRUE)
  if (length(x)) paste0(basename(f), ": ", trimws(x))
})))

cat("Aire y centrado (como la maqueta aprobada, a 1280 px)\n")
# Bajo el nombre de un artículo van una o dos líneas, y después el texto con aire. Y donde
# termina uno transcrito, otra línea dice que sigue la ley.
pantalla(1280, "light")
apretados <- character(0)
for (p in PAGINAS) {
  abrir(paste0(p, ".html"))
  aire <- js("JSON.stringify([...document.querySelectorAll('.titulo-articulo')].flatMap((h) => { const r = []; let a = h; for (let e = h.nextElementSibling; e && e.matches('.linea, .articulo, .transcripcion'); e = e.nextElementSibling) { const t = e.matches('.linea') ? e : (e.firstElementChild ?? e); r.push([t.getBoundingClientRect().top - a.getBoundingClientRect().bottom, e.matches('.linea') ? 4 : 16, h.textContent]); a = e; } return r; }).filter(([d, m]) => d < m - 0.5).concat([...document.querySelectorAll('.articulo > .linea')].flatMap((l) => { const c = (e) => e.getBoundingClientRect(); return [[c(l).top - c(l.previousElementSibling).bottom, 24, 'entre la transcripción y la ley'], [c(l.nextElementSibling).top - c(l).bottom, 12, 'entre la línea y lo que sigue']]; }).filter(([d, m]) => d < m - 0.5)).map(([d, m, t]) => t + ': ' + d + ' px'))")
  aire <- unlist(jsonlite::fromJSON(aire))
  if (length(aire) > 0L) apretados <- c(apretados, paste0(p, ", ", aire))
}
comprobar("las líneas de un artículo no quedan apretadas", apretados)

pantalla(1280, "dark"); abrir("index.html"); buscar("reglamento interno")
d <- jsonlite::fromJSON(js("
(() => {
  const c = (x) => x.getBoundingClientRect(), q = (x) => document.querySelector(x);
  const campos = [...document.querySelectorAll('.buscador-lista')].map((l) => { const s = c(l.querySelector('select')), f = c(l.querySelector('svg')); return { alto: s.height, izq: s.left, der: s.right, centro: (f.top + f.bottom - s.top - s.bottom) / 2, borde: s.right - f.right }; });
  const res = [...document.querySelectorAll('.resultado')].map((x) => c(x));
  const e = getComputedStyle(q('#filtro-tipo'));
  return JSON.stringify({ campos, entrada: c(q('#buscador-entrada')).height, columna: c(q('#buscador')).width,
    relleno: [e.paddingTop, e.paddingBottom, e.paddingLeft], esquema: getComputedStyle(document.documentElement).colorScheme,
    conteo: c(q('#buscador-estado')).top - c(q('#buscador-filtros')).bottom,
    entre: res.slice(1).map((x, i) => x.top - res[i].bottom) });
})()"))
comprobar("la columna mide 720 px", cuando(d$columna != 720, paste(d$columna, "px")))
comprobar("el campo y los tres filtros miden 60 px de alto",
          c(cuando(d$entrada != 60, paste("el campo mide", d$entrada)),
            cuando(nrow(d$campos) != 3L || any(d$campos$alto != 60), paste(d$campos$alto, collapse = ", "))))
comprobar("la flecha está al centro del filtro y a 24 px del borde",
          cuando(any(abs(d$campos$centro) > 0.5) || any(abs(d$campos$borde - 24) > 0.5),
                 sprintf("centro %s, borde %s", d$campos$centro, d$campos$borde)))
comprobar("el texto del filtro está al centro y a 24 px del borde",
          cuando(d$relleno[1] != d$relleno[2] || d$relleno[3] != "24px", paste(d$relleno, collapse = ", ")))
comprobar("40 px entre filtros, 80 al conteo y 96 entre normas",
          c(cuando(any(abs(d$campos$izq[-1] - d$campos$der[-3] - 40) > 1), "entre filtros"),
            cuando(d$conteo < 80, paste("al conteo:", d$conteo)),
            cuando(any(d$entre < 96), paste("entre normas:", min(d$entre)))))

cat("Lo que dice el buscador\n")
LEER <- "JSON.stringify([...document.querySelectorAll('.resultado')].map((x) => ({ nombre: x.querySelector('.resultado-nombre').textContent, slug: x.querySelector('.resultado-nombre a').pathname.split('/').pop().replace('.html', ''), linea: x.querySelector('.linea')?.textContent ?? '', aviso: [...x.querySelectorAll('.resultado-aviso')].map((a) => a.textContent).join(' '), articulos: [...x.querySelectorAll('.resultado-articulo')].filter((a) => a.checkVisibility()).length, todos: x.querySelectorAll('.resultado-articulo').length, boton: x.querySelector('.buscador-mas')?.textContent ?? '' })))"
ver_todo <- function() while (isTRUE(js("!document.getElementById('buscador-mas').hidden"))) {
  n <- js("document.querySelectorAll('.resultado').length")
  js("document.getElementById('buscador-mas').click()")
  esperar_a(sprintf("document.querySelectorAll('.resultado').length > %d", n), "la tanda siguiente")
}
ver_todo()
r <- jsonlite::fromJSON(js(LEER))
# Una ficha o una pregunta frecuente firmada no es una norma: dice que es una
# interpretacion, y no tiene vigencia.
pieza <- grepl("^Interpretación institucional: ", r$linea)
comprobar("cada resultado dice de qué tipo de fuente viene", {
  # «Ley, 2026» o, si la norma se llama por su nombre, «Decreto con fuerza de ley 2, de 2009».
  mal <- !pieza & !sub("( [0-9.]+)?,.*", "", r$linea) %in% TIPOS_NORMA
  cuando(any(mal), paste(r$nombre, r$linea)[mal]) })
comprobar("cada norma dice su vigencia o trae un aviso", {
  mal <- !pieza & !grepl("Vigen", r$linea) & !nzchar(r$aviso); cuando(any(mal), r$nombre[mal]) })
comprobar("los avisos son los de los datos", {
  # Por la direccion de la norma y no por su nombre: dos pueden llamarse igual.
  esperado <- vapply(match(r$slug, slugs), function(i) if (is.na(i)) "" else
    paste(vapply(normas[[i]][["avisos"]], function(a) paste0(a[["rotulo"]], ". ", a[["corto"]]),
                 character(1)), collapse = " "), character(1))
  cuando(any(esperado != r$aviso), paste(r$nombre, r$aviso)[esperado != r$aviso]) })
vieja <- function(s) s %in% slugs[campo(function(n) n[["vigencia"]][["estado"]]) %in% c("sustituido", "sin_efecto")]
comprobar("lo que dejó de regir va al final, salvo que sea lo primero que se encontró", {
  donde <- setdiff(which(vieja(r$slug)), 1L)
  cuando(length(donde) == 0L || min(donde) <= max(which(!vieja(r$slug))), paste(r$slug[donde], "en el lugar", donde)) })
comprobar("un artículo a la vista por norma, y los demás tras su botón", {
  mal <- r$articulos > 1L | (r$todos > 1L) != grepl("^Ver [0-9]+ (artículo|página|parte)s? más$", r$boton)
  cuando(any(mal), paste(r$nombre, r$articulos, r$boton)[mal]) })
js("document.querySelector('.resultado .buscador-mas').click()")
comprobar("el botón muestra los demás", cuando(
  jsonlite::fromJSON(js(LEER))$articulos[1] != r$todos[1], "siguen ocultos"))
comprobar("con una búsqueda escrita no se ve el resto de la página",
          cuando(js("document.querySelector('#title-block-header').checkVisibility()"), "el título de la portada sigue a la vista"))

# Quien escribe el numero de una norma que dejo de regir la busca a ella.
numero <- Filter(function(n) identical(n[["vigencia"]][["estado"]], "sin_efecto"), normas)
if (length(numero) > 0L) {
  n <- numero[[1]]; abrir("index.html"); buscar(paste("resolución", n[["numero"]]))
  q <- jsonlite::fromJSON(js(LEER))$slug
  comprobar("y buscada por su número, sale primero", cuando(
    !q[1] %in% c(n[["slug"]], unlist(n[["grupo_acto"]][["otros_miembros"]])), paste("primero sale", q[1])))
  abrir("index.html"); buscar("reglamento interno"); ver_todo()
}

cat("Filtros\n")
total <- nrow(r)
filtrar("tipo", "Dictamen"); ver_todo()
r2 <- jsonlite::fromJSON(js(LEER))
comprobar("por tipo, solo quedan los de ese tipo", cuando(
  nrow(r2) == 0L || nrow(r2) >= total || any(sub(",.*", "", r2$linea) != "Dictamen"), paste(r2$nombre, r2$linea)))
filtrar("anio", "2022"); ver_todo()
r3 <- jsonlite::fromJSON(js(LEER))
comprobar("dos filtros a la vez se suman", cuando(
  nrow(r3) == 0L || any(!grepl("^Dictamen, 2022", r3$linea)), paste(r3$nombre, r3$linea)))
filtrar("tema", "formación ciudadana"); filtrar("anio", "1990")
comprobar("sin resultados lo dice y ofrece quitar los filtros", c(
  cuando(js("document.getElementById('buscador-estado').textContent") !=
           "No se encontró nada para «reglamento interno» con estos filtros.",
         js("document.getElementById('buscador-estado').textContent")),
  cuando(js("document.getElementById('buscador-quitar').hidden"), "no aparece el botón")))
js("document.getElementById('buscador-estado').textContent = ''; document.getElementById('buscador-quitar').click()")
esperar_a("/^\\d+ (norma|resultado)s/.test(document.getElementById('buscador-estado').textContent)", "quitar filtros")
comprobar("y al quitarlos vuelve todo", cuando(
  !grepl(paste0("^", total, " "), js("document.getElementById('buscador-estado').textContent")), "el conteo no volvió"))
# Dos cambios seguidos, con los datos llegando tarde: lo de la busqueda anterior no se
# mezcla con lo de la ultima. El retraso se pone aqui, porque en local no lo hay.
abrir("index.html")
red("new Promise((r) => setTimeout(r, 800)).then(() => f(...a))")
js("(() => { const c = document.getElementById('buscador-entrada'); c.value = 'sostenedor'; c.dispatchEvent(new Event('input')); })()")
esperar_a("/^\\d/.test(document.getElementById('buscador-estado').textContent)", "buscar con retraso")
js("(() => { const s = document.getElementById('filtro-tipo'); s.value = 'Dictamen'; s.dispatchEvent(new Event('change')); })()")
Sys.sleep(3); ver_todo()
r4 <- jsonlite::fromJSON(js(LEER))
comprobar("si el filtro cambia antes de que lleguen los datos, queda solo lo último", c(
  cuando(any(!grepl("^Dictamen,", r4$linea)), paste(r4$nombre, r4$linea)[!grepl("^Dictamen,", r4$linea)]),
  cuando(anyDuplicated(r4$slug) > 0L, "hay normas repetidas"),
  cuando(as.integer(sub(" .*", "", js("document.getElementById('buscador-estado').textContent"))) != nrow(r4), "el conteo no es el de la lista")))
# Con el teclado: pedir mas resultados no puede dejar a la persona sin lugar.
abrir("index.html"); buscar("estudiantes")
antes <- js("document.querySelectorAll('.resultado').length")
js("(() => { const m = document.getElementById('buscador-mas'); m.focus(); m.click(); })()")
esperar_a(sprintf("document.querySelectorAll('.resultado').length > %d", antes), "ver más resultados")
comprobar("al pedir más resultados, el teclado queda en el primero de los nuevos", cuando(
  js("[...document.querySelectorAll('.resultado')].indexOf(document.activeElement.closest('.resultado'))") != antes,
  "el foco quedó en otra parte"))
# Sin conexion a medio camino.
abrir("index.html")
red("Promise.reject(new TypeError('sin red'))")
js("(() => { const c = document.getElementById('buscador-entrada'); c.value = 'sostenedor'; c.dispatchEvent(new Event('input')); })()")
esperar_a("/^No se/.test(document.getElementById('buscador-estado').textContent)", "avisar que falló la conexión")
comprobar("si la conexión falla, lo dice", cuando(
  !grepl("^No se pudieron cargar", js("document.getElementById('buscador-estado').textContent")), "dice otra cosa"))
abrir("index.html"); buscar("sostenedor")
opciones <- jsonlite::fromJSON(js("JSON.stringify(Object.fromEntries([...document.querySelectorAll('#buscador-filtros select')].map((s) => [s.dataset.filtro, [...s.options].slice(1).map((o) => o.value)])))"))
comprobar("las opciones son los tipos, temas y años que hay", c(
  # Los tipos de mas solo pueden ser los de las piezas firmadas, si hay alguna.
  cuando(!all(campo(function(n) n[["tipo_etiqueta"]]) %in% opciones$tipo) ||
           (length(opciones$tipo) > length(unique(campo(function(n) n[["tipo_etiqueta"]]))) &&
              !fs::file_exists(fs::path(SITIO, "piezas.html"))), "tipos"),
  cuando(!setequal(opciones$tema, unlist(lapply(normas, function(n) n[["tema"]]))), "temas"),
  cuando(!setequal(opciones$anio, campo(function(n)
    if (is.null(n[["anio"]])) "sin año determinado" else as.character(n[["anio"]]))), "años")))

cat("Llegar por un enlace\n")
norma <- normas[[match(con_articulos, slugs)]]
ancla <- norma[["articulos"]][[length(norma[["articulos"]]) %/% 2L]][["id"]]
tapados <- character(0)
for (ancho in c(1280, 390)) {
  pantalla(ancho, "light"); abrir(paste0(con_articulos, ".html#", ancla))
  Sys.sleep(0.5)
  ok <- js(sprintf("(() => { const h = document.getElementById(%s), c = h.getBoundingClientRect(); const e = document.elementFromPoint(c.left + 5, c.top + c.height / 2); return c.top >= 0 && c.bottom <= innerHeight && (e === h || h.contains(e)); })()",
                   jsonlite::toJSON(ancla, auto_unbox = TRUE)))
  if (!isTRUE(ok)) tapados <- c(tapados, paste0("#", ancla, " a ", ancho, " px"))
}
comprobar(sprintf("el título del artículo queda a la vista (%s#%s)", con_articulos, ancla), tapados)
pantalla(390, "light"); abrir("acerca.html")
comprobar("en un teléfono, el pie parte donde parte el texto", cuando(
  js("Math.abs(document.querySelector('.nav-footer p').getBoundingClientRect().left - document.querySelector('main h1').getBoundingClientRect().left) > 1"),
  "el pie quedó corrido"))
# Un resultado de la misma pagina: la busqueda la tiene oculta y hay que llegar igual.
pantalla(1280, "light"); abrir(paste0(con_articulos, ".html")); buscar("director")
llego <- js(sprintf("(async () => { const a = [...document.querySelectorAll('.resultado a')].find((x) => x.pathname === location.pathname && x.hash && x.checkVisibility()); if (!a) return 'no hay un resultado de esta página'; a.click(); await new Promise((r) => setTimeout(r, 500)); const h = document.getElementById(decodeURIComponent(a.hash.slice(1))), c = h.getBoundingClientRect(); return h.checkVisibility() && c.top >= 0 && c.top < innerHeight ? '' : 'el artículo ' + a.hash + ' no queda a la vista'; })()"))
comprobar("un resultado de la misma página lleva a su artículo", cuando(nzchar(llego), llego))
abrir(paste0(con_articulos, ".html"))
faltan <- setdiff(vapply(norma[["articulos"]], function(a) a[["id"]], character(1)),
                  jsonlite::fromJSON(js("JSON.stringify([...document.querySelectorAll('#TOC a')].map((a) => decodeURIComponent(a.hash.slice(1))))")))
comprobar("el índice de la norma lista todos sus artículos", faltan)

}, finally = { b$close(); detener_servidor(servidor$pid) })

cat(sprintf("\nfallas: %d\n", fallas))
if (fallas > 0L) quit(status = 1L)
