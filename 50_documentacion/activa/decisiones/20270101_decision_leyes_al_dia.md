# Decisión: las leyes al día, y a quién se aplica cada texto

> **Destino:** `50_documentacion/activa/decisiones/20270101_decision_leyes_al_dia.md`
> **Fecha:** 2027-01-01, sesión 8. **Autor:** Área de Monitoreo.
> **Origen:** siete decisiones del titular, tomadas de a una, con alternativas y maqueta.
> **Se construyó en:** `50_documentacion/encargos/202701/20270101_leyes_bien_leidas/`.

---

## 1. Un artículo con dos textos muestra los dos

Ley Chile guarda aparte lo que cambia con el traspaso a cada Servicio Local. En los
establecimientos de Costa Central rige ese otro texto desde el 1 de julio de 2025
(Resolución Exenta 7.343, de 2025); en los municipales y particulares, el general.

**Se decidió** mostrar el general y, debajo, el otro, con un rótulo que dice a quién se
aplica. Son cinco artículos: 46 y 89 de la Ley General de Educación, 7 y 8 de la Ley 19.979
y trigésimo séptimo transitorio de la Ley 20.845. Un sexto, el 4 bis de la Ley de
Subvenciones, solo existe para los Servicios Locales, y la página lo dice.

**Por qué importa:** en el texto general el Consejo Escolar es consultivo; en un Servicio
Local resuelve sobre el calendario y el reglamento interno.

**El Estatuto Docente lleva solo un aviso.** El texto del traspaso conserva artículos que
una ley posterior derogó, y el general no trae los cambios del traspaso: ninguno sirve
solo. Cotejarlos es trabajo de convivencia y del área jurídica.

**Se descartó** mostrar solo el texto de los Servicios Locales: el sitio es público y lo
usarán también establecimientos que no lo son.

## 2. De los códigos, una selección que se declara

**Se decidió** publicar 73 artículos del Código Penal, los que pueden aparecer en una
situación de convivencia, y los artículos 173 a 178 del Código Procesal Penal. La página lo
dice y enlaza el código completo. Convivencia puede agregar otros en la primera reunión:
se suman a `seleccion`, en `20_insumos/curaduria/metadatos_curados.json`.

| Materia | Artículos del Código Penal |
|---|---|
| Amenazas, lesiones, maltrato, armas y desórdenes | 268 bis, 288 bis, 296, 297, 297 bis, 298, 397 a 401, 401 bis, 402, 403, 403 bis a 403 septies, 494 |
| Menores: sustracción, abandono, entrega | 142, 346 a 352, 355, 357 |
| Delitos sexuales | 361, 362, 363, 365 bis, 366, 366 bis, 366 ter, 366 quáter, 367, 367 ter a 367 octies, 368, 368 bis, 368 bis A, 368 ter, 369, 369 bis A, 369 ter, 369 quinquies, 370, 370 bis, 371, 372, 372 bis, 372 ter |
| Intimidad y acoso en lugares públicos | 161-A, 161-B, 161-C, 161-D, 494 ter |
| Responsabilidad, inhabilidades, suicidio y trata | 10, 39 bis, 39 ter, 393, 393 bis, 411 bis, 411 ter, 411 quáter |

## 3. Las leyes dicen que rigen, y con qué versión

**Se decidió** que las leyes, los decretos y los códigos comprobados en Ley Chile digan
«Vigente, versión del…» en vez de «Vigencia sin confirmar». Vale para 23 normas,
comprobadas el 1 de enero de 2027. La Ley 20.911 dice solo «Vigente»: Ley Chile fecha su
versión antes de su publicación, y es un error. Los dictámenes y las circulares siguen igual: su
vigencia no se comprueba ahí.

La maqueta aprobada decía que el Código Penal tiene 618 artículos vigentes. Son 626: los
cuenta la corrida, sin los derogados.

## 4. Un artículo que no se exige, o que ya no rige, lo dice antes de su texto

El Decreto 315 muestra en Ley Chile un requisito para dirigir que rigió hasta el 31 de
diciembre de 2026 (artículo 11, letra a) y límites de niños por adulto que se exigen desde
el 1 de enero de 2028 (artículo 10). Las fechas están en los artículos transitorios de otro
decreto, el 241, de 2017.

**Se decidió** mostrar un aviso con su fuente antes del texto de esos dos artículos. Una
nota en la ficha no basta: está plegada, y quien cita el artículo no la ve. Los avisos se
declaran en `avisos_articulos`, en `20_insumos/curaduria/metadatos_curados.json`.

## 5. Lo mismo vale para la Ley General de Educación y la Ley de Subvenciones

Diez artículos más se mostraban como exigibles y todavía tienen plazo o condición: nueve de
la Ley General de Educación (10, 13, 16 D a 16 H, 16 J y 25) y el 6 de la Ley de
Subvenciones. Los 16 D a 16 H son el plan de gestión y el reglamento interno: los
establecimientos subvencionados tienen hasta el 1 de abril de 2027.

**Se decidió** poner en cada uno el mismo aviso de la sección 4. Los textos, lo que se dejó
fuera y la fecha en que se revisa cada aviso:
`50_documentacion/andamios/20270101_propuesta_avisos_plazos_v1.md`.

**Regla desde ahora:** al cargar o actualizar una ley se leen sus artículos transitorios, los
de la ley que la modificó y las notas que Ley Chile muestra junto a cada artículo.

## 6. Un texto superado por una ley posterior también lo dice

Al comprobar todo otra vez aparecieron documentos que siguen formalmente vigentes, o cuya
vigencia no se puede confirmar, pero que muestran algo que una ley posterior cambió.

**Se decidió** agregar ocho avisos:

| Dónde | Qué dice |
|---|---|
| Dictámenes 52 y 77 | Son anteriores a la Ley 21.809: falta el informe previo de la comisión para expulsar o cancelar la matrícula |
| Ley 21.128, artículo 1, y Ley 20.845, artículo 2 | Ese procedimiento cambió después, y dónde está el que rige |
| Ley 20.536, artículo único | El encargado de convivencia es hoy el coordinador de convivencia educativa |
| Estatuto Docente, artículos 18 M, 18 N, 18 Ñ y 18 S | Pueden estar rigiendo con otro texto, y hay que confirmarlo antes de aplicarlos |

El último no afirma qué texto rige, porque Ley Chile no lo resuelve. La comprobación
completa: `50_documentacion/andamios/20270101_verificacion_normativa_v1.md`.

**Regla desde ahora:** la pregunta no es solo si un documento rige, sino si una ley posterior
cambió lo que dice.

## 7. Un artículo que cambió otra norma lo dice

En 11 leyes del sitio hay 48 artículos que muestran lo que agregaron o reemplazaron en otra
norma el día en que se dictaron (el titular aprobó la línea con un primer recuento de 37, que
no contaba la Ley 19.968 ni el artículo 88 de la Ley 21.430). Ese texto pudo cambiar después, y hoy no lo advierten. Y el
Decreto 24 dice que el Consejo Escolar es consultivo, y en un Servicio Local resuelve en dos materias.

**Se decidió,** para el segundo encargo:

- **Una línea en esos artículos:** «Este artículo cambió otra norma. Lo que rige hoy se lee en
  ella», con su enlace cuando está en el sitio. La pone el programa, no se escribe a mano.
- **Un aviso en el Decreto 24,** artículos 2 y 5: en un Servicio Local el Consejo Escolar
  resuelve sobre el calendario y el reglamento interno (Ley 19.979, artículo 8, en el texto que
  rige ahí).

**Corregido el 2027-01-02:** esta sección decía que el Consejo Escolar se exige en cada
establecimiento desde julio de 2026. Se exige en los que reciben subvenciones o aportes del
Estado. Los demás forman un Comité de Buena Convivencia Educativa u otra instancia parecida
(Ley General de Educación, artículo 15; Resolución Exenta 852, punto V.8.1).

La preparación: `50_documentacion/andamios/20270101_brief_circulares_protocolos_v1.md`.
