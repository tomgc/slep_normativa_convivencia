# Normativa de convivencia educativa

Biblioteca pública de la normativa chilena que regula la convivencia escolar, del
**SLEP Costa Central**. Es la base de un motor de orientación en construcción: una
persona experta describirá una situación, sin datos de identificación, y recibirá lo
que conviene tener presente, con su fundamento vigente. El motor complementa su
criterio; no decide ni redacta respuestas. El propósito y sus bordes están en
`50_documentacion/activa/decisiones/20261231_decision_proposito_alcance.md`, y la ruta
en `50_documentacion/activa/50_ruta_desarrollo.md`.

Hoy está construida la biblioteca. El sitio es estático: la búsqueda corre completa en
el navegador. Se busca **por artículo** y no por documento, porque lo que se necesita
encontrar es "ley X, artículo Y".

**Sitio publicado:** <https://tomgc.github.io/slep_normativa_convivencia/>

---

## Qué contiene

42 normas: leyes, códigos, decretos con fuerza de ley, decretos supremos, circulares,
resoluciones exentas y dictámenes de la Superintendencia de Educación. De los dos códigos
se publica una selección de artículos. Y cuatro documentos que **orientan y no obligan**: dos
del Ministerio de Educación y dos protocolos de JUNJI. Cada uno dice quién lo publica y que
no es una norma. De los de JUNJI va solo la ficha, con su índice y el enlace, porque su texto no
se puede reproducir sin permiso escrito.

Además de la página de cada norma, el sitio ofrece **páginas temáticas** que
cruzan lo que dicen todas las fuentes sobre una misma materia, y un bloque de
**normas relacionadas** al final de cada norma (sustitución, modificación, remisión
textual y tema compartido), derivado de datos del pipeline y no de una lectura
interpretativa.

Cada norma dice qué se sabe de ella. Una ley, un decreto o un código comprobado en Ley
Chile dice **«Vigente, versión del…»**, con la fecha que trae su propio PDF. Mientras nadie
lo compruebe, una norma aparece como **«Vigencia sin confirmar»**. Las que dejaron de regir, las anteriores a una ley que
cambió su materia y los documentos que no son la norma completa llevan un aviso con su
fuente, en su página y en los resultados. Se declara en
`20_insumos/curaduria/metadatos_curados.json`.

Bajo el nombre de un artículo puede haber una o dos líneas. Las hay de cuatro clases:

- **Su última modificación**, según Ley Chile
  (`20_insumos/curaduria/modificaciones_ley_chile.json`).
- **De qué norma es**, si una ley lo transcribe para modificar a otra. El artículo 16 B que
  trae la Ley 21.809 se titula «Artículo 16 B de la Ley General de Educación», que es como
  se cita.
- **Que cambió a otra norma.** 48 artículos muestran lo que agregaron o reemplazaron en otra
  el día en que se dictaron. La línea dice cuál es y, si está en el sitio, lleva a ella. Si no
  está, advierte que pudo cambiar o dejar de regir.
- **Que hay otro texto para los establecimientos de los Servicios Locales**, que va debajo
  del general. Ocurre en cinco artículos. Un sexto, el 4 bis de la Ley de Subvenciones,
  solo existe para ellos.

Todos provienen de **fuentes oficiales** (Biblioteca del Congreso Nacional,
Ministerio de Educación, Superintendencia de Educación, JUNJI). Los PDF se conservan en el
repositorio tal como se descargaron, sin edición de ninguna clase, con dos excepciones: de los
protocolos de JUNJI no hay PDF, y el de los lineamientos sobre desregulación emocional va sin
los créditos, que dicen algo personal de quienes participaron, ni el índice, el anexo y la
bibliografía. La ficha enlaza al documento completo. Los PDF de
`20_insumos/normativa/` son la fuente legal de verdad: el pipeline solo los lee.

El texto que muestra el sitio es **transcripción literal** del PDF. No hay
resúmenes, paráfrasis ni interpretaciones: la única limpieza que aplica el
pipeline es unir palabras cortadas por guion al final de línea, colapsar espacios
y quitar encabezados y pies repetidos de página. En las circulares largas y las
orientaciones, además, cada nota al pie va al final de la sección que la llama y las
tablas se leen celda por celda. No cambia ni una letra.

Once documentos se publican con una **transcripción automática todavía sin revisar**,
señalada en todas partes: nueve son escaneos sin texto, y los Dictámenes 75 y 78 traen
un texto que ya venía de un reconocimiento automático. También tres secciones de la
Circular 707, que salen de páginas escaneadas. Esa transcripción no es cita textual:
para citar, vale el PDF.

> **Este sitio no es asesoría jurídica ni una fuente oficial.** Ante cualquier
> discrepancia, manda el texto publicado en el Diario Oficial.

---

## Estructura

```
slep_normativa_convivencia/
├── 00_run_all.R                 orquestador (punto de entrada único)
├── 00_escanear_proyecto.R       escáner de estructura
├── 00_ocr_documentos.R          OCR de escaneos (herramienta, no paso del pipeline)
├── 00_ocr_vision.swift          auxiliar de OCR (framework Vision de macOS)
├── _quarto.yml                  configuración del sitio
├── 10_utils/                    utilidades y configuración
│   ├── 10_utils.R               bootstrapping (instalar_si_falta, log_msg)
│   ├── 10_configuracion.R       rutas, constantes, taxonomías
│   ├── 10_anclas.R              conserva el identificador de cada artículo publicado
│   ├── 10_curaduria.R           reglas de la vigencia, los avisos (de una norma o de un artículo) y las selecciones
│   ├── 10_ley_chile.R           versión de cada norma y qué ley modificó cada artículo
│   ├── 10_citas.R               cómo se reconoce que un texto cita a una norma
│   ├── 10_atribucion.R          de qué norma es un artículo transcrito en otra, y cuál cambió
│   ├── 10_secciones.R           lectura de circulares largas y orientaciones por secciones
│   └── 10_locale.R              guarda de locale UTF-8 (copia del kit)
├── 20_insumos/
│   ├── normativa/               los PDF que se publican, read-only
│   ├── normativa_con_notas/     siete PDF con notas al margen: qué ley modificó qué
│   ├── normativa_servicio_local/ de dónde sale lo que rige solo en los Servicios Locales
│   ├── ocr/                     transcripción de los escaneos (curada a mano)
│   ├── curaduria/               metadatos que aporta el equipo, no un script
│   └── curaduria/piezas/        fichas, FAQ y glosario (solo se publica lo firmado)
├── 30_procesamiento/            manifiesto, extracción, segmentación,
│                               relaciones, generación, render, índice
├── 40_salidas/
│   ├── datos/                   JSON estructurado (versionado)
│   ├── sitio_src/               .qmd generados (no versionado)
│   └── sitio/                   HTML renderizado + índice Pagefind (no versionado)
├── 50_documentacion/            política, decisiones, andamios, estructura
└── tests/                       pruebas de los datos, el buscador y la interfaz
```

La convención de carpetas y su justificación viven en
`50_documentacion/activa/POLITICA_PROYECTO.md` (copia de la del kit del Área).

---

## Cómo regenerar todo

Requiere R (≥ 4.5), [Quarto](https://quarto.org) y Node (para Pagefind).

```bash
cd /ruta/a/slep_normativa_convivencia
Rscript -e 'source("00_run_all.R"); run_all()'
```

`run_all()` reconstruye **todo** `40_salidas/` desde `20_insumos/` sin
ningún paso manual: extrae el texto de cada PDF, lo segmenta por artículo, escribe
el JSON, genera los `.qmd`, renderiza el sitio y construye el índice de búsqueda.

Etapas sueltas, solo para depurar:

```bash
Rscript -e 'source("00_run_all.R"); run_all(only = 31)'   # solo extracción
Rscript -e 'source("00_run_all.R"); run_all(from = 34)'   # desde la generación de páginas
```

---

## Incorporar una norma nueva

1. Dejar el PDF en `20_insumos/normativa/` con nombre canónico
   `<tipo>_<numero>_<materia>.pdf`, donde `<tipo>` es uno de `ley`, `dfl`,
   `dto`, `circular`, `rex`, `dictamen`. Un código no lleva número: `codigo_penal.pdf`.
   Tampoco una `orientacion` ni un `protocolo`, que llevan su `nombre` en la curaduría.
   Lo que se baja de Ley Chile va **sin notas al margen**. Antes de cargar algo se mira si se
   puede reproducir y si dice algo personal de alguien (`50_documentacion/activa/50_biblioteca_documentos.md`).
2. Correr el pipeline:

   ```bash
   Rscript -e 'source("00_run_all.R"); run_all()'
   ```

3. Leer el bloque **CURACIÓN PENDIENTE** que el pipeline imprime al final: dice
   qué metadatos no pudo derivar del documento (título, año, tema) para esa norma
   en concreto.
4. Curar lo que falte en `20_insumos/curaduria/metadatos_curados.json`, siempre
   con su campo `fuente_*`.
5. Declarar su vigencia en el mismo archivo, si se comprobó. Si no, el sitio la publica
   como «Vigencia sin confirmar». Si es una ley, un decreto o un código, agregar qué norma
   modificó cada artículo en `20_insumos/curaduria/modificaciones_ley_chile.json`.
6. Volver a correr, correr las pruebas y commitear, con `40_salidas/datos/` incluido.

No hay más pasos manuales. El **paso 30** compara la huella de cada documento
contra la corrida anterior y clasifica el corpus en *sin cambio / nuevo /
modificado*; solo lo nuevo y lo modificado se vuelve a extraer.

La huella **no es solo el PDF**: incluye la transcripción OCR cuando existe, de
modo que corregir una página de OCR también marca el documento como modificado y
la corrección llega al sitio. Incluye además el programa que lee los PDF: si cambia la
forma de leer, se vuelve a leer todo. Y **la fecha de modificación no cuenta, manda el
hash**: clonar el repositorio o restaurar un respaldo cambia el mtime de todo sin
cambiar un byte, y eso no es motivo para reprocesar nada.

---

## Las citas no se rompen

Cada artículo tiene una dirección (`<norma>.html#art-16-b`) que otras personas copian en
sus documentos. `40_salidas/datos/anclas_publicadas.json` guarda las que ya se
publicaron. En cada corrida, cada artículo recupera la suya aunque a la norma se le
agregue otro o su texto se lea mejor; si una fuera a desaparecer, la corrida se detiene y
dice cuál. La lista solo crece y no se edita a mano.

---

## Pruebas

```bash
Rscript tests/probar_anclas.R       # la regla que conserva las anclas
Rscript tests/probar_curaduria.R    # las reglas de vigencia y avisos
Rscript tests/probar_modificaciones.R   # lo guardado de Ley Chile, contra los PDF con notas
Rscript tests/probar_encabezados.R  # todo artículo se reconoce y ninguna nota quedó en el texto
Rscript tests/probar_atribucion.R   # cada artículo transcrito dice de qué norma es
Rscript tests/probar_servicio_local.R   # los textos que rigen solo en los Servicios Locales
Rscript tests/probar_secciones.R    # las circulares largas se leen completas y por secciones
Rscript tests/revisar_lista_maestra.R   # la lista maestra, contra el sitio y los archivos
Rscript tests/inventario_anclas.R   # toda cita publicada sigue llevando a su artículo
Rscript tests/medir_buscador.R      # diez consultas de evaluación
Rscript tests/medir_interfaz.R      # el sitio en un navegador, claro y oscuro (usa Chrome)
```

`probar_atribucion.R`, `probar_curaduria.R`, `probar_secciones.R` y las tres últimas miran el sitio ya construido. Cómo se ve el sitio lo decide la guía de
estilo gráfico del Área; lo que hay que respetar está al comienzo de
`30_procesamiento/34_plantillas_sitio/estilo.css`.

---

## Publicación

Cada push a `main` dispara `.github/workflows/publicar.yml`, que corre el
pipeline completo en un runner limpio, corre las pruebas y, solo si pasan todas, publica
`40_salidas/sitio/` en GitHub Pages. El sitio que se ve en línea siempre sale de una corrida reproducible, no
de una carpeta subida a mano.

---

## Documentos escaneados: OCR y su revisión

Nueve de los PDF son escaneos de imagen (medido el 2027-01-02): `circular_193`, `circular_812`,
la lámina de la 586 (`circular_586_tea`), `rex_482_reglamentos_b`, `rex_594`, `rex_651`,
`rex_808`, `rex_852` y `rex_860`. De ellos se obtuvo una transcripción automática con `00_ocr_documentos.R`, que
**no es parte del pipeline** y se corre una sola vez por documento nuevo.

Su salida vive en `20_insumos/ocr/<slug>/pagina_NNN.txt`, una página por archivo,
y **se versiona**: el equipo la va a corregir a mano, y una corrección humana que
la siguiente corrida sobreescribe no es una corrección, es una pérdida.

El estado de cada documento vive en `20_insumos/curaduria/metadatos_curados.json`,
campo `origen_texto`:

| Valor | Significado |
|---|---|
| `capa_texto_pdf` | El PDF trae texto seleccionable. Es cita textual. |
| `ocr_pendiente_revision` | Transcripción automática sin revisar. **No es cita textual.** |
| `ocr_revisado` | Transcripción revisada y validada por el equipo. |

### Cómo revisar una transcripción

1. Abrir el PDF en `20_insumos/normativa/<slug>.pdf` y el archivo
   `20_insumos/ocr/<slug>/pagina_001.txt` lado a lado.
2. Corregir el `.txt` contra la página. No se reordena ni se reformatea: solo se
   corrige lo que el reconocedor leyó mal.
3. Repetir por cada página.
4. Cambiar `origen_texto` a `ocr_revisado` en
   `20_insumos/curaduria/metadatos_curados.json` y anotar quién y cuándo en
   `fuente_origen_texto`.
5. Correr `Rscript -e 'source("00_run_all.R"); run_all()'` y commitear.

Mientras el estado sea `ocr_pendiente_revision`, el sitio lo avisa en un recuadro
antes del texto ("Texto obtenido por OCR; el PDF oficial es la fuente") y lo repite
en una línea bajo cada página.

### Regenerar el OCR (solo macOS)

```bash
Rscript 00_ocr_documentos.R                  # solo los que faltan
Rscript 00_ocr_documentos.R --rehacer        # rehace todos (sujeto a compuerta)
Rscript 00_ocr_documentos.R --forzar <slug>  # rehace ESE, saltando la compuerta
```

Requiere `pdftoppm` (`brew install poppler`) y las Command Line Tools de Xcode.
Nadie más necesita correrlo: la transcripción está versionada y el pipeline la
lee ya escrita.

**La compuerta protege el trabajo de revisión.** `--rehacer` se detiene, sin
tocar nada, si detecta que un documento puede llevar corrección humana:

| Condición | Qué la dispara |
|---|---|
| Estado revisado | `origen_texto` vale `ocr_revisado` en la curaduría |
| Página modificada | alguna `pagina_NNN.txt` difiere del hash que registró el manifiesto al generarla |

El aborto nombra el documento y la condición. La única forma de pasar es
`--forzar <slug>`, y aun así la herramienta **respalda primero** las páginas
actuales en `_archivo/AAAAMMDD/ocr_<slug>/`. Los hashes de referencia son la
huella del momento de generación y no se recalculan sobre páginas que la
herramienta no regeneró: si se recalcularan, la compuerta nunca detectaría nada.

**El reconocedor no es determinista.** Medido el 2026-08-25 sobre el corpus
completo: rehacer los 4 documentos con la misma entrada devolvió **3 de 75
páginas distintas**, y en las tres el resultado nuevo era peor ("educacionai"
por "educacional", "profesor jete" por "profesor jefe"). Consecuencia práctica:
regenerar no es una operación neutra ni idempotente, y por eso la transcripción
se versiona como insumo en vez de reconstruirse en cada corrida.

---

## Licencia

El **código** de este repositorio es MIT. La licencia **no alcanza** a los
documentos normativos de `20_insumos/normativa/`, `20_insumos/normativa_con_notas/` y
`20_insumos/normativa_servicio_local/`: son normas jurídicas chilenas
de acceso público y documentos oficiales del Ministerio de Educación, cuyo régimen lo fija la
ley, no este repositorio.
