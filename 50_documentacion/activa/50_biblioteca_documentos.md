# Biblioteca de documentos: lista maestra y reglas

> **Destino:** `50_documentacion/activa/50_biblioteca_documentos.md`
> **Fecha:** 2027-01-01, sesión 7. **Autor:** Área de Monitoreo.
> **Estado:** vigente. Las reglas las fijó y aprobó el titular el 2027-01-01. La 12 entró con el encargo del 2027-01-02.
> **La lista:** `50_documentacion/activa/50_lista_maestra_documentos.csv`, una fila por documento.

---

## 1. Reglas

1. **Primero la lista.** Todo documento que el motor necesita tiene su fila antes de descargarse, cargarse o citarse. La lista es la única fuente sobre su estado: otro documento puede enlazarla, no repetirla.
2. **Siempre al día.** Se actualiza en el momento en que algo cambia y en cada revisión programada (sección 4): leyes, decretos, circulares, dictámenes, oficios, orientaciones y fallos. Las noticias van en su propia lista.
3. **Un orden para conseguir cada documento.** El de la sección 2.
4. **Una fuente se revisa entera.** Se recorren todas sus secciones, y lo que no entra queda escrito con su motivo. La revisión siguiente parte de ahí y mira solo lo nuevo. Ya están hechas:
   - Superintendencia de Educación: `50_documentacion/andamios/20270101_revision_superintendencia_v1.md`.
   - Ministerio de Educación, Subsecretaría de Educación Parvularia y JUNJI: `50_documentacion/andamios/20270101_revision_ministerio_junji_v1.md`.
5. **De un escaneo se pide el original digital** antes de transcribirlo, con una sola solicitud por institución. El original ahorra la transcripción y su aprobación. Mientras llega, se carga transcrito y con su rótulo.
6. **La aprobación es del equipo de convivencia.** Solo ese equipo aprueba una transcripción. Ningún script ni sesión la marca por su cuenta.
7. **Se aprueba por orden de uso:** primero lo que citan las cuatro rutas del piloto, después el resto por tanda de carga.
8. **Si cambia el archivo, la aprobación vuelve a «Pendiente».** Lo que se aprobó era otro texto. Al reemplazar un archivo se actualizan su huella y su fecha de descarga.
9. **Al cambiar una ley, un decreto o un código por su versión nueva se actualizan tres cosas a la vez:** el PDF, su fila en la lista y sus modificaciones en `20_insumos/curaduria/modificaciones_ley_chile.json`, que se leen de las notas al margen de Ley Chile. Si la versión no coincide, la corrida se detiene. (Se suma con el encargo de las leyes al día, que es el que agrega ese archivo.)
10. **La lista se comprueba en cada publicación.** Si se contradice o no coincide con el sitio, no se publica (sección 5).
11. **Antes de cargar una norma se mira qué la cambió y qué tiene plazo.** En una ley: sus artículos transitorios, los de la ley que la modificó y las notas que Ley Chile muestra junto a cada artículo. En una circular: la lista maestra y el Diario Oficial, porque el PDF oficial suele ser el original. En un dictamen o una circular se compara además su contenido con las leyes posteriores: puede no estar derogado y aun así haber quedado superado. Lo que se encuentre va en un aviso antes del texto (decisiones `20270101_decision_leyes_al_dia.md` y `20270101_decision_circulares_orientaciones.md`).
12. **Antes de cargar un documento se mira si se puede reproducir y si dice algo personal de alguien.** Si quien lo escribió pide permiso, va solo su ficha, con el índice y el enlace, y el permiso lo pide el titular. Si dice algo de una persona (su salud, su condición), esas páginas no entran al repositorio, ni en el texto ni en el PDF. Ver `20270101_decision_circulares_orientaciones.md`, secciones 3 y 4.

## 2. Cómo se consigue un documento

| Paso | Quién | Qué hace | Cuándo se pasa al siguiente |
|---:|---|---|---|
| 1. Sesión | El asistente | Lo descarga con un programa desde la sesión de trabajo | El sitio rechaza programas o no responde |
| 2. Navegador | El asistente | Abre el sitio en el navegador de la aplicación y lo descarga ahí, todo en un solo archivo comprimido por tanda. El titular acepta un aviso de guardado, en su computador | El sitio tampoco lo entrega |
| 3. Consola | Quien ejecuta en la consola | Lo intenta desde la máquina, con su propia conexión | No resulta |
| 4. Titular | Titular | Lo consigue: lo baja a mano o lo pide a la institución | |

- **El paso 3 se salta si el sitio rechaza programas:** la consola es otro programa y recibe el mismo rechazo. Sirve cuando la sesión no alcanza un sitio que sí está abierto.
- Cada intento queda en la columna «Intentos de descarga», con lo que respondió el sitio.
- Solo valen fuentes oficiales. Una copia de un tercero sirve para orientarse, nunca para citar.
- Un rechazo del sitio no se rodea: se pasa al paso siguiente.
- Los archivos quedan en `40_salidas/intermedios/textos_por_cargar/`, en la máquina con macOS, hasta que un encargo los carga. Esa carpeta no se publica. El enlace y la huella permiten volver a obtenerlos.
- **La sesión necesita el computador conectado.** La Superintendencia y los sitios del Ministerio cierran la conexión a lo que corre en la nube. Desde el computador del titular responden.
- **JUNJI:** su sitio de transparencia rechaza programas, pero la misma página enlaza un almacén de documentos que los acepta. Se mira ahí primero.
- **Ley Chile:** se descarga sin notas al margen y se registra la fecha de la versión. Las notas se leen en la misma página, antes de descargar: dicen qué ley cambió cada artículo. Se mira siempre si hay otra versión que espera una fecha o un evento.

## 3. Qué dice cada fila

| Grupo | Columnas |
|---|---|
| Qué es | Identificador, documento, tipo, número, año, organismo, materia |
| Para qué sirve | Fuerza (obliga, interpreta, orienta o caso resuelto), alcance, tanda de carga, rutas que lo usan |
| Si rige | Vigencia y su fuente, versión oficial, versión en el sitio, reemplazado por |
| Cómo se consiguió | Enlace oficial, estado, fecha y vía de descarga, intentos |
| Integridad | Archivo, páginas, huella (md5) y forma del texto |
| Aprobación | Estado de la transcripción, aprobación de convivencia, quién y cuándo |
| En la biblioteca | Estado, fecha de incorporación, nombre en el sitio |
| Seguimiento | Fecha de ingreso a la lista, última revisión, siguiente paso, responsable, observaciones |

**Aprobación de convivencia:**

| Valor | Cuándo |
|---|---|
| No requiere | El texto viene digital desde la fuente oficial: no hay transcripción que aprobar. Si unas páginas del PDF son un escaneo, como en la Circular 707, queda «Pendiente» por ellas. También lo que no se va a citar |
| Pendiente | Es un escaneo, y nadie de convivencia ha comparado su transcripción con el original |
| Con observaciones | Lo revisaron y pidieron correcciones |
| Aprobada | Lo compararon completo. Lleva el cargo de quien aprobó y la fecha |

En «Aprobada por» va el cargo, no el nombre: el repositorio es público. Para que el sitio muestre una transcripción como revisada, la misma aprobación se declara en `20_insumos/curaduria/metadatos_curados.json`. La comprobación de la sección 5 detiene si no coinciden.

**Fecha de incorporación:** el día en que el documento quedó en el sitio. Mientras no esté, va vacía.

**Incorporado en otra ficha:** el documento no tiene página propia. El sitio muestra de él unos pocos artículos dentro de otra norma, y la observación dice cuáles. Es el caso de los textos que rigen solo en los Servicios Locales.

**En el sitio, solo su ficha:** la página dice qué es, quién lo publica, en qué página trata cada cosa y dónde se lee. El texto no está, porque quien lo escribió no deja reproducirlo.

**Reglas de la tabla:** no se borra una fila ni se reutiliza un identificador. Una edición nueva del mismo documento conserva su fila. Lo que se descarta queda como «No se incorpora», con el motivo. Las fechas van como año, mes y día (2027-01-31). El separador es el punto y coma.

## 4. Revisiones

| Cuándo | Qué se mira | Quién |
|---|---|---|
| Cada lunes, hasta el 30 de abril de 2027 | Solo lo publicado en la semana: la Superintendencia (sobre todo la circular de medidas disciplinarias), el Diario Oficial y las normas que usan las cuatro rutas (`50_busqueda_mensual.md`) | Tarea programada. Avisa en una línea si no hay nada |
| El día 5 de cada mes | Normas y pronunciamientos nuevos o modificados, versiones de Ley Chile, pendientes y noticias (`50_busqueda_mensual.md`) | Tarea programada. Entrega las filas nuevas y las que cambian, para aprobarlas |
| En cada publicación del sitio | Que la lista no se contradiga y coincida con el sitio | El proceso de publicación, sin intervención |
| Al abrir y al cerrar una sesión | Que la lista diga lo mismo que el sitio y los archivos | Quien trabaja en la sesión |
| Cuando convivencia o Monitoreo detecta un cambio | Ese documento y las rutas que lo citan | Quien lo detecta avisa; Monitoreo actualiza |

**Las dos tareas programadas usan el computador del titular,** porque varios sitios no responden desde la nube. Si está apagado, buscan el extracto que publican el Diario Oficial y Ley Chile, y dicen qué quedó sin revisar.

**Noticias.** Tienen su propia lista, `50_lista_noticias.csv`, que nace con la primera revisión. Cada una lleva fecha, medio, título, una frase propia, enlace y aprobación. Una noticia nunca funda una orientación. Si anuncia una norma, la norma entra a la lista maestra y se busca su texto oficial.

## 5. Cómo se comprueba

Desde la raíz del proyecto:

```
Rscript tests/revisar_lista_maestra.R
```

Se detiene si la lista se contradice, si no coincide con el sitio, si un archivo cambió, si una aprobación no tiene quién ni cuándo, o si el archivo se volvió a descargar después de aprobado. Avisa de las revisiones atrasadas (más de 35 días). Si todo calza, deja una vista en Excel en `40_salidas/intermedios/lista_maestra.xlsx`, con el resumen, lo que falta conseguir y lo que falta aprobar, en el orden en que conviene aprobarlo. El script no escribe la lista.

Cada publicación corre la misma comprobación con `--sin-vista`, que no escribe el Excel (`.github/workflows/publicar.yml`). Ahí no están los archivos descargados, que viven en la máquina con macOS: para ellos solo avisa.
