# `20_insumos/normativa_con_notas/`: qué ley modificó cada artículo

🔒 **Solo lectura.** Son siete documentos de Ley Chile con las notas al margen, las que
dicen qué ley o decreto cambió cada artículo y en qué fecha. **No se publican:** al
leerlos, las notas se mezclan con el articulado. El sitio usa la versión sin notas, que
está en `20_insumos/normativa/` con el mismo nombre.

Para qué se guardan:

- **Comprueban los datos.** `20_insumos/curaduria/modificaciones_ley_chile.json`, de donde
  el sitio saca la última modificación de cada artículo, se contrasta con ellos en
  `tests/probar_modificaciones.R`. Cubren siete normas. Las demás del archivo se leyeron en
  Ley Chile el 2027-01-01 y no tienen aquí un PDF que las respalde.
- **Conservan las notas explicativas.** Las que siguen importando están en la ficha de su
  norma (decretos 315 y 453). Las demás hablan de plazos ya cumplidos,
  como la primera calificación docente, de 1994, y se leen solo aquí.

Una nota que cae justo después de otra baja en la página, a veces hasta el artículo
siguiente. Para saber de qué artículo habla se lee la norma que la nota nombra.

| Documento | md5 |
|---|---|
| `dfl_1_estatuto_asistentes_educacion.pdf` | `ef06d576613e2923cd31d2679bde9e55` |
| `dfl_315_perdida_reconocimiento_oficial.pdf` | `c1e73c44b614fdfde4281d9936011483` |
| `dto_24_consejos_escolares.pdf` | `ab6ae7d78a26b866e1230db5fc5e03b0` |
| `dto_453_estatuto_docente.pdf` | `8d9ec3e5a6bcd9b52f758c27e4277041` |
| `dto_565_centros_padres_apoderados.pdf` | `f45241109e5126acf197fcd8367eec00` |
| `ley_19979_jornada_escolar_completa.pdf` | `52b8b63b0d27ddbab493e809ed6b5754` |
| `ley_20845_inclusion_escolar.pdf` | `37db6c0f310d02eba3a0c87ca25cd071` |
