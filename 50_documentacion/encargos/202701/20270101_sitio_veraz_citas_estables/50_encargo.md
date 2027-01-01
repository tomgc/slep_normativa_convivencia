# Encargo autónomo dirigido por meta: el sitio dice la verdad y ninguna cita se rompe

> Los encargos 1 y 2 de la ruta, juntos, más los filtros, la guía de estilo gráfico
> en todo el sitio, las pruebas en cada publicación y la documentación al día. El
> código ya está escrito y probado: viaja como nueve parches, uno por tarea. Aquí se
> instalan, se comprueban en esta máquina y se publican.

## 0. Contrato

- **Meta:** que quien busca vea el tipo, el estado y los avisos de cada norma antes de usarla, que una cita ya copiada siga llevando a su artículo aunque el corpus crezca, y que el sitio completo siga la guía de estilo gráfico del Área; publicado.
- **EXPEDIENTE:** `50_documentacion/encargos/202701/20270101_sitio_veraz_citas_estables`; ORIGEN: ninguno
- **MARCO:** `$HERRAMIENTAS_DEV_PATH/encargos_autonomos/marco_encargo.md`, md5 `9642af2152bd7b9fe780b842b868a548`
- **ENTORNO:** la consola en la máquina con macOS del titular, en la raíz de `slep_normativa_convivencia`, rama `main`. Con red. Nadie está mirando
- **EJECUCIÓN:** celda C-COD; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- **ESTIMACIÓN:** 25 min (rango 15 a 60; celda C-COD con `claude-opus-5-6`, n = 5 encargos)
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 6: C1, C4, C6 y C8); anexo al final
- **PUSH:** autorizado: un push normal a `origin main`, con la FASE R en `APROBADO` o `APROBADO CON ADVERTENCIAS` y las PRUEBAS en verde (sin Chrome, bastan las otras cuatro). Publicarlo vuelve a construir el sitio, y esa publicación corre las mismas pruebas antes de reemplazarlo
- **Grafo:** T1 → T2 → T3 → T4 → T5 → T6 → T7 → T8 → T9
- **PEDIDOS:** P12 y los encargos 1 y 2 de `50_documentacion/activa/50_ruta_desarrollo.md`

En lo que sigue, `<EXP>` es el expediente, `<A>`, `<EXP>/anexos` e `<I>`,
`40_salidas/intermedios` (git la ignora).

**INSUMOS,** todos en `<A>`:

| archivo | qué es |
|---|---|
| `50_t1_puerta_abierta.patch` a `50_t9_documentos.patch` | un parche por tarea, sobre el commit `efc338d`, en cadena |
| `50_md5_por_tarea.txt` | el md5 de cada archivo cuando su tarea queda bien instalada |
| `50_instalar.sh`, `50_verificar.R` | instalan un parche en el índice y lo comparan con esa tabla |
| `50_pruebas.sh` | las cinco pruebas del proyecto, en una línea |
| `50_texto_intacto.R` | compara cada texto legal con el del commit de partida |
| `50_0_entorno_esperado.txt` | lo que la sonda del entorno tiene que dar |
| `maqueta_buscador.html` | la maqueta de los resultados que aprobó el titular |

La misma maqueta como imagen está en `<I>/maqueta_buscador.png`, fuera de git a propósito:
al entregarla recibió una marca de origen, y los ganchos no dejan publicar una imagen que
la traiga. Si falta, se mira el HTML.

Además, del repositorio de la guía, solo para comparar:
`$HERRAMIENTAS_DEV_PATH/../slep_guia_estilo_grafico/40_salidas/linea_editorial/33_variables_color.css`.

**ALCANCE.** Cada tarea toca solo las rutas que su parche trae; la lista exacta es la
columna `ruta` de `50_md5_por_tarea.txt` en las filas de esa tarea. De todas, además:
`<EXP>/` (menos este archivo) y `50_documentacion/encargos/50_indice_encargos.md`. En la
FASE 0, si existe, `50_documentacion/andamios/registro_errores_sesion07.md`, que se
commitea con el encargo.

**PRUEBAS.** `bash <A>/50_pruebas.sh`, con `medir.R --timeout=600`, esperado
`anclas: 0 | curaduria: 0 | citas: 848 de 848 | buscador: 8 de 10 | interfaz: 0`.
Existen desde T7; antes, cada tarea dice cuáles corren. Miran `40_salidas/sitio`, así que
el pipeline va primero. T8 y T9 no cambian nada de lo que ellas miran: su regresión se
anota como «sin cambio de conducta», y las PRUEBAS vuelven a correr en la FASE R.

**Condiciones de detención.** Solo estas congelan algo:

1. En T2, T4, T5, T6 o T7, las dos cifras de `citas` dejan de ser iguales y la causa no es la instalación → se congela esa tarea y las que siguen, y no se publica. Razón: publicar rompería enlaces que otras personas ya copiaron, y eso no se arregla después.
2. `50_texto_intacto.R` da un distinto → se congela todo lo que sigue y no se publica. Razón: el sitio mostraría como texto de una norma algo que la norma no dice.

Cualquier estado, conteo o resultado no enumerado aquí se resuelve con la escala de
decisión del marco, se anota y se sigue.

**Autorizaciones,** que el titular da al lanzar este encargo: escribir en
`20_insumos/curaduria/metadatos_curados.json` lo que trae el parche de T3 y nada más;
entre ello, las cinco fuentes de los años de los dictámenes 65, 71 y 78, del DFL 1 y del
Decreto 315, que quedan a nombre del Área; instalar en la biblioteca de R del usuario los
paquetes que las pruebas pidan (`chromote`, `servr` y los que estos necesiten) y correr
`npm ci`; devolver con `git restore -- <ruta>` un archivo de `40_salidas/datos/` que el
pipeline acaba de regenerar; borrar `<I>/sitio_base`, `<I>/sitio_roto` e `<I>/fotos`, que
crea este mismo encargo, también antes de volver a crearlos; y el push de la línea
`PUSH:`. Nada más de esta clase.

## 1. Estado de partida

- El repositorio estaba en `efc338d`, igual a `origin/main`, con un solo archivo sin seguimiento, el registro de errores de la sesión (hipótesis, se mide en FASE 0 con H1 y H2).
- El pipeline completo corre y no cambia ningún dato versionado (hipótesis, se mide en FASE 0 con H4). En la copia de prueba, en Linux con R 4.5.2 y Quarto 1.9.38, cada parche se instaló sobre el anterior y los datos regenerados salieron iguales byte a byte.
- Chrome está instalado en la máquina (hipótesis, se mide en FASE 0 con H5). Lo usa solo la prueba de la interfaz.
- El sitio tiene 25 normas, 806 segmentos con ancla y 17 páginas de tema, es decir, 848 direcciones que alguien pudo citar (hipótesis, se mide en T2).
- El buscador resuelve 8 de las 10 consultas de evaluación, y tiene que seguir así (hipótesis, se mide en FASE 0 con H4).

## 2. Contexto

El sitio se construye con `00_run_all.R`, un script por paso en `30_procesamiento/`: PDF →
texto → JSON por norma (`32_…`) → relaciones (`33_…`) → páginas (`34_…`) → Quarto (`35_…`) →
índice del buscador (`36_…`). `run_all()` corre todo; `run_all(from = 34)`, desde las páginas;
`run_all(only = c(32, 33))`, solo esos. `40_salidas/datos/` se versiona; lo demás de
`40_salidas/`, no. Cada push a `main` reconstruye y publica el sitio con
`.github/workflows/publicar.yml`.

Lo que hace cada parche, para poder explicar un resultado distinto:

- **Anclas.** El identificador de un artículo repetido lleva un sufijo que cuenta los anteriores, y agregar uno los corría. `10_utils/10_anclas.R` le devuelve a cada artículo el que ya se publicó, que está en `40_salidas/datos/anclas_publicadas.json`. La lista solo crece, y si un ancla se perdiera, el paso 32 se detiene antes de escribir.
- **Vigencia.** El sitio decía «vigente» de toda norma sin declaración. Ahora dice «Vigencia sin confirmar», y solo una persona la saca de ahí, con fuente, en la curaduría.
- **Decreto 315.** Estaba como decreto con fuerza de ley por el nombre de su archivo. Al corregirlo, las normas que lo citan pasan a enlazarlo (fuente: `relaciones.json` en el parche de T3). La dirección de su página sigue siendo la misma.

## 3. Decisiones del titular que rigen

| decisión | dónde se aplica |
|---|---|
| Hacer juntos los encargos 1 y 2, en un solo encargo grande (2026-12-31) | la forma del encargo |
| Los cinco avisos y su texto, para los dictámenes 65 y 78, la Resolución 482, la 181 y la 586; y escribirlos en la curaduría (2026-12-31) | T3 y T4 |
| «Vigencia sin confirmar» para toda norma cuya vigencia nadie comprobó (2026-12-31) | T3 a T6 |
| El Decreto 315 se rotula como decreto supremo (2026-12-31) | T3 |
| La maqueta de los resultados, `maqueta_buscador.html` (2026-12-31) | T6 y T7 |
| Para toda interfaz, la guía de estilo gráfico es obligatoria; que respire y dé paz; en todo el sitio (2026-12-31) | T5 a T7 |
| El texto legal no se corrige ni se resume; lo interpretativo no se publica sin firma | 🔒 1, 2 y 4 |
| La dirección del sitio y quién autoriza publicar no se tocan ni se mencionan | todo el encargo |
| El repositorio es público: ni datos personales, ni credenciales, ni rutas de la máquina, ni los archivos de la tipografía gobCL | 🔒 5 |
| Todo lo que firma el Área va a su nombre, sin nombrar a la herramienta | commits, log y anexos |
| La carpeta `Claude outputs/` no se usa | no aplica: lo de trabajo va en `<I>` |

## 4. Invariantes (🔒)

Se miden en la FASE R. En esta tabla, `\|` es la barra vertical.

| 🔒 | por qué | comando y valor |
|---|---|---|
| 1. Ningún texto legal cambia | El sitio cita normas; una letra distinta es un riesgo jurídico | `Rscript --no-init-file <A>/50_texto_intacto.R --desde=efc338d`, `normas: 25 \| segmentos: 806 \| distintos: 0`. Control: con `--plantar` da `distintos: 1` |
| 2. El corpus y las transcripciones no se tocan | Son la fuente legal y trabajo de personas | `git diff --name-only efc338d HEAD -- 20_insumos ':!20_insumos/curaduria/metadatos_curados.json' \| wc -l \| tr -d ' '`, `0`. Control: sin la exclusión da `1` |
| 3. Toda cita publicada sigue funcionando | Otras personas las copiaron en sus documentos | `Rscript tests/inventario_anclas.R \| grep '^publicadas'`, `publicadas_que_resuelven: 848 de 848`. Control: `tests/probar_anclas.R`, que planta un artículo agregado y uno borrado |
| 4. Nada interpretativo se publica sin firma | Invariante del proyecto | `ls 40_salidas/sitio \| grep -c '^pieza'`, `0`. Control: `ls 40_salidas/sitio \| grep -c '^tema-'` da `17` |
| 5. Nada personal ni secreto sale al repositorio público | Ley de datos personales y credenciales | tres medidas. El ensayo del push con el gancho, `git push --dry-run origin HEAD >/dev/null 2>&1; echo $?`, `0`. Los archivos de tipografía, `git ls-files \| grep -ciE '[.](otf\|ttf\|woff2?)$'`, `0`; control: `git ls-files \| grep -cE '[.]css$'` da `2`. Las rutas de la máquina en lo que se agrega, `git diff efc338d HEAD \| grep '^+' \| grep -cF "$HOME"`, `0`; control: `printf '+%s\n' "$HOME" \| grep -cF "$HOME"` da `1` |

Si otra sesión publicó normas entre medio, los totales de 🔒 1 y 🔒 3 pueden ser mayores:
es PASA si `distintos` es `0` y las dos cifras de `publicadas` son iguales.

## 5. FASE 0

Los pasos del marco, sección 5. En el paso 3 entra también
`50_documentacion/andamios/registro_errores_sesion07.md`, si existe. En el paso 4, con `medir.R`:

- **H1:** `git branch --show-current; git diff --name-only efc338d HEAD -- $(grep -v '^#' <A>/50_md5_por_tarea.txt | cut -d'|' -f2 | sort -u) | wc -l | tr -d ' '`, esperado `main / 0`: nadie cambió lo que los parches tocan. Si no es `0`, se instala igual; donde un parche no calce, se resuelve a mano con `git apply --3way` y queda como duda.
- **H2:** `git status --porcelain --untracked-files=all | grep -v 50_log.md | wc -l | tr -d ' '`, esperado `0`, después del commit del paso 3.
- **H3:** la sonda: `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=<A>/50_0_entorno_esperado.txt | tail -1`, esperado `comparadas: 4 | difieren: 0`. La versión mínima de la consola para este modelo es la 2.1.354.
- **H4:** la línea base, en segundo plano y con `--timeout=600`. Si falta `node_modules/`, antes `npm ci`. `Rscript -e 'source("00_run_all.R"); run_all()' > /dev/null 2>&1; echo $?; git diff --quiet; echo $?; Rscript tests/medir_buscador.R 2>/dev/null | grep '^resueltas'`, esperado `0 / 0 / resueltas: 8 de 10`. Después, `rm -rf <I>/sitio_base; cp -R 40_salidas/sitio <I>/sitio_base`.
- **H5:** `Rscript -e 'if (!requireNamespace("chromote", quietly = TRUE)) install.packages("chromote", repos = "https://cloud.r-project.org"); cat(file.exists(chromote::find_chrome()))' 2>/dev/null`, esperado `TRUE`. Sin Chrome, la prueba de la interfaz no corre aquí: en PRUEBAS, `interfaz` queda como «no medible» con una duda, y el resto sigue, porque la publicación la corre antes de reemplazar el sitio.

## 6. Tareas

Todas siguen el mismo orden, y cada una deja el sitio funcionando:

1. `bash <A>/50_instalar.sh T<n>`, esperado `instalada: T<n> | comparados: <n> | difieren: 0`, con el número de la tabla.
2. El pipeline que dice la tabla, con `medir.R --timeout=600`, `Rscript -e 'source("00_run_all.R"); run_all(<…>)' > /dev/null 2>&1; echo $?`, esperado `0`; y `git diff --quiet; echo $?`, esperado `0`: lo regenerado es igual a lo que trajo el parche. Con `1`, el pipeline da otro dato en esta máquina: se lee `git diff`, se diagnostica la causa y se deja lo que trajo el parche (`git restore -- <ruta>`), que es lo que la publicación va a comparar.
3. Sus comprobaciones propias, aquí abajo.
4. Su commit, con `git commit -m '<asunto>'` sobre lo que el parche dejó en el índice, después de mirar que `git diff --cached --name-only` es la lista de la tabla.

| tarea | archivos | pipeline | asunto del commit |
|---|---|---|---|
| T1 | 2 | ninguno | `chore(gitignore): los archivos nuevos del corpus dejan de quedar ocultos` |
| T2 | 7 | `run_all()` | `feat(anclas): las citas publicadas no cambian aunque el corpus crezca` |
| T3 | 34 | `run_all(only = c(32, 33))` | `feat(vigencia): sin confirmar por defecto, con avisos y fuente` |
| T4 | 1 | `run_all(from = 34)` | `feat(paginas): avisos de vigencia y de alcance en cada norma` |
| T5 | 10 | `run_all(from = 33)` | `feat(sitio): guia de estilo grafico en todo el sitio` |
| T6 | 3 | `run_all(from = 34)` | `feat(buscador): tipo, estado y aviso en cada resultado` |
| T7 | 6 | `run_all(from = 34)` | `feat(buscador): filtros por tipo, tema y anio, y prueba de la interfaz` |
| T8 | 1 | ninguno | `ci(publicar): pruebas antes de publicar y paquetes de fecha fija` |
| T9 | 7 | ninguno | `docs(proyecto): readme, contrato y rutas al dia` |

### T1: los archivos nuevos se ven

ALCANCE: las rutas de T1 en la tabla de md5, `.gitignore` y `CLAUDE.md`.

El mismo comando antes y después de instalar, que es su control:
`git check-ignore --no-index 20_insumos/normativa/ley_99999_prueba.pdf 20_insumos/curaduria/piezas/borradores/faq_prueba.md 20_insumos/ocr/ley_99999_prueba/pagina_001.txt 40_salidas/datos/normas/ley_99999_prueba.json | wc -l | tr -d ' '`,
esperado antes `4` y después `0`. Y que lo que no se publica siga oculto:
`git check-ignore --no-index 40_salidas/sitio/index.html 40_salidas/sitio_src/index.qmd 40_salidas/intermedios/extraccion.json 20_insumos/normativa/datos.csv .Renviron | wc -l | tr -d ' '`,
esperado `5`.

El parche también declara en `CLAUDE.md` los dos componentes futuros en JavaScript y la
carpeta de datos del piloto. El hallazgo que dejó el kit para este proyecto
(`50_documentacion/diagnosticos/202612_fundacional/derivados/slep_normativa_convivencia/`,
en `herramientas_dev`) queda resuelto aquí: su propuesta cubría una de las cuatro rutas.
Se anota en el log como `dato`; en el kit no se escribe nada.

### T2: las citas congeladas

ALCANCE: las rutas de T2 en la tabla de md5.

- `Rscript tests/probar_anclas.R | tail -1`, esperado `fallas: 0`.
- `Rscript tests/inventario_anclas.R | grep '^publicadas'`, esperado `publicadas_que_resuelven: 848 de 848`.
- Ninguna página cambia: `diff -rq -x pagefind -x sitemap.xml <I>/sitio_base 40_salidas/sitio | wc -l | tr -d ' '`, esperado `0`.

### T3: la vigencia y los avisos, en los datos

ALCANCE: las rutas de T3 en la tabla de md5.

- `Rscript tests/probar_curaduria.R | tail -1`, esperado `fallas: 0`.
- `Rscript --no-init-file <A>/50_texto_intacto.R --desde=efc338d`, esperado `normas: 25 | segmentos: 806 | distintos: 0`.
- `Rscript -e 'e <- vapply(jsonlite::fromJSON("40_salidas/datos/catalogo.json", simplifyVector = FALSE)[["normas"]], function(n) n[["vigencia"]][["estado"]], ""); cat(sum(e == "sin_confirmar"), sum(e == "sustituido"), sum(e == "sin_efecto"), sum(e == "anterior"), sum(e == "vigente"))'`, esperado `21 1 2 1 0`.

### T4: los avisos, en las páginas

ALCANCE: las rutas de T4 en la tabla de md5.

- `grep -l 'Consta en:' 40_salidas/sitio/*.html | wc -l | tr -d ' '`, esperado `6`; en `<I>/sitio_base` da `1`.
- `citas`, como en T2.

### T5: la guía de estilo gráfico en todo el sitio

ALCANCE: las rutas de T5 en la tabla de md5.

- Los colores son los de la guía: `cmp 30_procesamiento/34_plantillas_sitio/variables_color.css "$HERRAMIENTAS_DEV_PATH/../slep_guia_estilo_grafico/40_salidas/linea_editorial/33_variables_color.css"; echo $?`, esperado `0`. Si la guía ya publicó otra versión, se deja la del parche, con una duda que diga qué cambió.
- `citas`, como en T2, y `Rscript tests/medir_buscador.R 2>/dev/null | grep '^resueltas'`, esperado `resueltas: 8 de 10`. El aviso de una transcripción va dentro de lo que se busca a propósito: al sacarlo, una consulta deja de encontrar su norma.

### T6: lo que dice cada resultado

ALCANCE: las rutas de T6 en la tabla de md5.

- `buscador` y `citas`, como en T5. El orden de los resultados no cambia en esta tarea ni en la que sigue: `tests/medir_buscador.R` repite esa lógica en R, y si una de las dos cambiara sola, la cifra dejaría de valer.

### T7: los filtros y la prueba de la interfaz

ALCANCE: las rutas de T7 en la tabla de md5.

- Las PRUEBAS completas.
- Que la prueba de la interfaz dispara, en dos pasos. El primero prepara una copia rota y va sin `medir.R`, porque borra: `rm -rf <I>/sitio_roto; cp -R 40_salidas/sitio <I>/sitio_roto; perl -pi -e 's/right: 24px;/right: 4px;/' <I>/sitio_roto/estilo.css`. El segundo la mide: `Rscript tests/medir_interfaz.R --sitio <I>/sitio_roto 2>/dev/null | tail -1`, esperado `fallas: 1`.
- Mirar, con la herramienta de lectura, tres imágenes de `Rscript tests/medir_interfaz.R --fotos <I>/fotos`: `resultados_dark_1280.png` contra `<I>/maqueta_buscador.png`, `index_light_1280.png` y `resultados_light_390.png`. Nada encimado, cortado ni oscuro. De la maqueta se compara la forma (tamaños, aire, lo que dice cada resultado), no el ejemplo: puede mostrar otra norma u otro extracto. Lo que no calce va como duda, con el nombre de la imagen.

### T8: las pruebas en cada publicación

ALCANCE: las rutas de T8 en la tabla de md5.

- `Rscript -e 'cat(length(yaml::read_yaml(".github/workflows/publicar.yml")[["jobs"]][["construir"]][["steps"]]))'`, esperado `18`.

En la copia de prueba se corrieron sus pasos, en orden, con la misma versión de R y los
mismos paquetes de fecha fija.

### T9: la documentación

ALCANCE: las rutas de T9 en la tabla de md5.

- Después de instalar y antes del commit, la fecha de hoy en la fila nueva de «Últimos cambios»: `perl -pi -e "s/^\| AAAA-MM-DD \| Ses/| $(date +%F) | Ses/" CLAUDE.md; grep -c "^| $(date +%F) | Ses" CLAUDE.md`, esperado `1`. El commit lleva `git add -- CLAUDE.md` antes.
- `50_documentacion/activa/ESTADO.md` y el registro de cambios del proyecto no se tocan: los escribe el cierre de la sesión.

## 7. Cierre

FASE R completa y FASE L, como dice el marco. En la FASE R:

- La segunda vía de la instalación es `Rscript --no-init-file <A>/50_verificar.R --tarea=final`, esperado en su última línea `comparados: 57 | difieren: 1`, y que la única distinta sea `CLAUDE.md`, por la fecha de T9.
- La segunda vía de los avisos es abrir tres páginas construidas y leerlas: `dictamen_078_detectores_revision_mochilas.html`, `rex_482_reglamentos_b.html` y `rex_181_celulares.html`, contra la tabla de avisos de `metadatos_curados.json`.
- Las PRUEBAS corren otra vez sobre un sitio construido completo, con `run_all()`, del commit final.
- Al terminar, `<I>/sitio_base`, `<I>/sitio_roto` e `<I>/fotos` se borran.

Si la publicación falla después del push, el sitio anterior sigue en línea: lo
comprueba quien redacta al evaluar, no este encargo.

**Fuera de este encargo, y por qué:** la lectura de los PDF y las notas al margen
(encargo 3, que necesita las anclas ya congeladas); la carga de los 24 textos (encargo 4,
espera las descargas); el orden de los resultados (encargo 5); los alias que se repiten
en cada página (se retiran con el motor nuevo); y los borradores de
`20_insumos/curaduria/piezas/borradores/`, que todavía dicen «Vigencia: vigente» y «Decreto
con Fuerza de Ley 315»: no se publican, corregirlos necesita la autorización del titular, y
si alguien firmara una ficha así, el paso 34 se detiene y dice qué línea borrar.

## Anexo de auditoría de redacción

- Nivel: 3 (puntaje 6: C1, C4, C6 y C8)
- Rondas: 2 de 3 (la primera, dos revisores independientes; la segunda, uno nuevo que no vio la primera)
- Capa 1: resumen | premisas 0 | cifras 0 | bloques 0 | bash 0 | secretos 0 | modelo 0 | no_reejecutables 0; --simular código 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: las de la sección 3
- Ronda 1: BLOQUEA 1, CORREGIR 26, MENOR 16
- Ronda 2: BLOQUEA 0, CORREGIR 7, MENOR 9
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 1
- MENOR abiertos: C-15, en parte: la fuente del Dictamen 52 sigue con minúscula después de dos puntos, porque ese campo no está entre los autorizados
- Puntos de elección resueltos (niveles 2 y 3): 9
- Límite declarado: no se corrió en macOS ni con bash 3.2 (se mide en la FASE 0 y en cada tarea), ni en GitHub Actions (sus pasos se corrieron en orden, con la misma versión de R y los mismos paquetes), ni en Safari o Firefox
- Condición de la sesión: completa

| comprobación | se plantó | tenía que dar | dio |
|---|---|---|---|
| texto legal intacto | una letra cambiada en memoria | `distintos: 1` | `distintos: 1` |
| citas publicadas | un identificador borrado de una página | una rota y código 1 | una rota y código 1 |
| anclas congeladas | un artículo agregado antes de otro, uno borrado, uno renumerado, un trozo corto | las cuatro reglas en PASA, y la borrada se detiene | lo mismo |
| instalación | la fecha de `CLAUDE.md` cambiada | `difieren: 1` | `difieren: 1` |
| interfaz | la flecha del filtro corrida 20 px | `fallas: 1` | `fallas: 1` |
| interfaz, resultados atrasados | sin la línea que descarta la búsqueda anterior | una falla | una falla |
| buscador | un mínimo de 9 | código 1 | código 1 |
| curaduría | una norma y un campo mal escritos | se detiene y los nombra | se detiene y los nombra |
| piezas firmadas | una ficha que copia «Vigencia: vigente» | el paso 34 se detiene | se detiene |
| gancho de publicación | un archivo de datos y un RUT | rechazado | rechazado |
