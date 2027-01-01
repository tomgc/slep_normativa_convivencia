# =============================================================================
# servidor_local.R - sirve el sitio construido en un puerto de esta maquina.
# -----------------------------------------------------------------------------
# Lo usan medir_buscador.R y medir_interfaz.R. Pagefind resuelve su indice por
# HTTP: abierto como archivo, el buscador no carga. Corre en un proceso aparte
# porque quien mide se queda esperando al navegador y no puede atender pedidos.
# Uso:  servidor <- levantar_servidor(SITIO)   -> list(base =, pid =)
#       tryCatch({ ... }, finally = detener_servidor(servidor$pid))
# =============================================================================

codigo_http <- function(url) {
  cod <- tryCatch(suppressWarnings(
    system2("curl", c("-s", "-o", "/dev/null", "-w", "%{http_code}", url),
            stdout = TRUE, stderr = FALSE)), error = function(e) "")
  if (length(cod) == 0L) "" else cod[[1L]]
}

puerto_libre <- function(candidatos) {
  for (p in candidatos) {
    if (!identical(codigo_http(sprintf("http://127.0.0.1:%d/index.html", p)), "200")) return(p)
  }
  stop("ningun puerto candidato esta libre: ", paste(candidatos, collapse = ", "))
}

levantar_servidor <- function(sitio) {
  puerto <- puerto_libre(8811:8830)
  base   <- sprintf("http://127.0.0.1:%d/", puerto)
  cmd_r <- sprintf("servr::httd(%s, port = %d, daemon = FALSE, browser = FALSE, verbose = FALSE)",
                   deparse(as.character(sitio)), puerto)
  interno <- paste0(shQuote(fs::path(R.home("bin"), "Rscript")), " -e ", shQuote(cmd_r),
                    " >/dev/null 2>&1 & echo $!")
  pid <- as.integer(system2("sh", c("-c", shQuote(interno)), stdout = TRUE))
  esperas <- 0L
  while (!identical(codigo_http(paste0(base, "index.html")), "200")) {
    if (esperas >= 120L) {
      detener_servidor(pid)
      stop("el servidor local no respondio 200 en ", base, " tras ", esperas, " esperas")
    }
    Sys.sleep(0.5); esperas <- esperas + 1L
  }
  list(base = base, pid = pid)
}

# Sin esto un fallo de la medicion deja el servidor vivo ocupando el puerto, y la
# corrida siguiente mide contra un sitio que puede no ser el que le pidieron.
# NO se usa on.exit(): en Rscript, on.exit() en el nivel superior se asocia a la
# expresion de nivel superior en curso y no al fin del script, de modo que no
# dispara nunca al terminar (verificado: dos corridas dejaron dos servidores
# vivos, 8811 y 8812). tryCatch(finally=) si dispara, y tambien con error.
detener_servidor <- function(pid) {
  if (length(pid) == 0L || is.na(pid)) return(invisible(NULL))
  suppressWarnings(tools::pskill(pid))
  invisible(NULL)
}
