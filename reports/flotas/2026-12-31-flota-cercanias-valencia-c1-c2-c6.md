# Flota de Cercanías de Valencia — líneas C1, C2 y C6 (datos públicos agregados)

- **Fecha del informe:** 2026-12-31
- **Agente:** `flotas`
- **Estado del dato:** `por_confirmar` (cifras agregadas de prensa oficial y fuentes públicas; no es un registro oficial de flota)
- **Alcance:** líneas electrificadas del núcleo de Cercanías de València: C1 València Nord–Gandia, C2 València Nord–Xàtiva–Moixent y C6 València Nord–Castelló de la Plana.
- **Fuente de verdad de este informe:** `data/flota/maquinas.json` → array `flota_series` (actualizado 2026-12-31). Los registros `M-001`..`M-004` y `C-001`..`C-006` de los JSON siguen siendo **de ejemplo (ficticios)** y no representan a esta flota.

> **Aviso.** Este informe resume información **pública y agregada por serie** (notas de prensa oficiales, FAQ de Renfe y prensa especializada), no un registro oficial de flota: no hay números de unidad, kilometraje, mantenimiento, base ni reparto por línea. No es un documento apto para operar, mantener ni certificar material rodante. Los datos de ejemplo restantes no sirven para operar.

## 1. Resumen

| Serie | Unidades | Líneas | Composición | Plazas | Longitud | Vel. máx. | Situación | Estado del dato |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Serie 447 | 34 en servicio (agosto 2026) | C1, C2, C6 | 3 coches | 549 | sin dato | 120 km/h (por confirmar) | En servicio; sustitución progresiva | por_confirmar |
| Serie 464 (Civia) | 7 en servicio (agosto 2026) | C1, C2, C6 | por confirmar (4 coches según fuente no oficial) | 600 | 80,30 m | sin dato | En servicio; sustitución progresiva | por_confirmar |
| Serie 465 (Civia) | 41 previstas (22 desde agosto 2026 + 19 en 2027) | C1, C2, C6 | 5 coches articulados | sin dato | 98,05 m | sin dato | Incorporación progresiva en sustitución de la flota anterior | por_confirmar |

- Total flota que opera en C1/C2/C6 a agosto de 2026: **34 × Serie 447 + 7 × Serie 464 = 41 unidades**.
- Sustitución progresiva por **41 unidades Civia Serie 465** procedentes del núcleo de Madrid: **22 incorporadas desde agosto de 2026** y **19 a lo largo de 2027** (FAQ Renfe, agosto 2026).

## 2. Ficha — `SER-447`

- **Nombre:** Serie 447
- **Tipo / serie:** unidad múltiple de cercanías (tracción no declarada en las fuentes consultadas; inferencia a partir de operar en líneas electrificadas)
- **Estado del dato:** por confirmar
- **Fuente y fecha:** Ministerio de Transportes (nota de prensa 18-08-2026); Renfe, FAQ agosto 2026; Wikipedia «Serie 447 de Renfe» (no oficial). Consulta 2026-12-31.
- **Última actualización:** 2026-12-31

| Campo | Valor |
| --- | --- |
| ID de flota (agregado de serie) | SER-447 |
| Serie | Serie 447 |
| Unidades en servicio (agosto 2026) | 34 |
| Líneas | C1, C2, C6 |
| Años de fabricación | 1992–2001 (otra fuente: 1992–1994; por confirmar) |
| Unidades fabricadas en la serie | 183 |
| Fabricantes | CAF, Alstom, Siemens, ABB, Adtranz |
| Propietario | sin dato |
| Base / depósito | sin dato |
| Composición | 3 coches |
| Plazas totales (sentadas + de pie) | 549 |
| Longitud | sin dato |
| Velocidad máxima | 120 km/h (otra fuente: 160 km/h; por confirmar) |
| Estado | en servicio; sustitución progresiva por Serie 465 |
| Kilometraje / mantenimiento | sin dato |

**Riesgos y alertas:** antigüedad elevada (fabricación 1992–2001) y sustitución en curso; sin datos públicos de mantenimiento para valorar estado técnico. Cualquier decisión de mantenimiento corresponde al responsable certificado.

**Datos que faltan:** número de unidad individual, kilometraje, último/próximo mantenimiento, base/depósito, reparto por línea, longitud, número de serie de componentes.

## 3. Ficha — `SER-464`

- **Nombre:** Serie 464 (familia Civia)
- **Tipo / serie:** unidad múltiple de cercanías
- **Estado del dato:** por confirmar
- **Fuente y fecha:** Renfe, FAQ agosto 2026; Ministerio de Transportes (nota 18-08-2026); Wikipedia «Civia» (no oficial); Railin.net (no oficial). Consulta 2026-12-31.
- **Última actualización:** 2026-12-31

| Campo | Valor |
| --- | --- |
| ID de flota (agregado de serie) | SER-464 |
| Serie | Serie 464 (familia Civia) |
| Unidades en servicio (agosto 2026) | 7 |
| Líneas | C1, C2, C6 |
| Años de fabricación | 2004–2010 |
| Fabricantes | CAF, Alstom, Siemens, Bombardier |
| Propietario | sin dato |
| Base / depósito | sin dato |
| Composición | por confirmar (4 coches según fuente no oficial; descripción oficial ambigua) |
| Plazas totales | 600 (fuente no oficial / prensa especializada) |
| Longitud | 80,30 m |
| Velocidad máxima | sin dato |
| Estado | en servicio; afectada por la sustitución progresiva por Serie 465 |
| Kilometraje / mantenimiento | sin dato |

**Riesgos y alertas:** composición no confirmada (discrepancia entre fuentes) y sustitución en curso.

**Datos que faltan:** composición confirmada por fuente oficial, velocidad máxima, número de unidad individual, kilometraje, mantenimiento, base/depósito, reparto por línea.

## 4. Ficha — `SER-465`

- **Nombre:** Serie 465 (familia Civia)
- **Tipo / serie:** unidad múltiple de cercanías
- **Estado del dato:** por confirmar
- **Fuente y fecha:** Renfe, FAQ agosto 2026; Ministerio de Transportes, documento de la Serie 465; Ministerio de Transportes, nota 18-08-2026; Railin.net (no oficial). Consulta 2026-12-31.
- **Última actualización:** 2026-12-31

| Campo | Valor |
| --- | --- |
| ID de flota (agregado de serie) | SER-465 |
| Serie | Serie 465 (familia Civia) |
| Unidades previstas | 41 (22 incorporadas desde agosto 2026; 19 previstas en 2027) |
| Líneas | C1, C2, C6 |
| Procedencia | núcleo de Cercanías de Madrid |
| Años de fabricación | 2008–2010 |
| Fabricantes | Alstom, Vossloh |
| Propietario | sin dato |
| Base / depósito | sin dato |
| Composición | 5 coches articulados |
| Plazas totales | sin dato |
| Longitud | 98,05 m |
| Velocidad máxima | sin dato |
| Estado | incorporación progresiva en sustitución de la flota anterior |
| Kilometraje / mantenimiento | sin dato |

**Riesgos y alertas:** plan de incorporación con fechas agregadas (agosto 2026 / 2027) pero sin calendario oficial de unidades individuales; plazas y velocidad sin dato.

**Datos que faltan:** plazas totales, velocidad máxima, número de unidad individual y fecha de cada incorporación, kilometraje, mantenimiento, base/depósito, reparto por línea.

## 5. Discrepancias

| Serie | Dato | Versión A | Versión B | Tratamiento |
| --- | --- | --- | --- | --- |
| 447 | Velocidad máxima | 120 km/h (fuente principal) | 160 km/h (otra fuente) | Se recoge 120 km/h y se marca «por confirmar» |
| 447 | Años de fabricación | 1992–2001 (fuente principal) | 1992–1994 (otra fuente) | Se recoge 1992–2001 y se marca «por confirmar» |
| 464 | Composición | 4 coches (fuente no oficial) | Descripción oficial ambigua («dos coches con cabina, un remolque de piso bajo…») | «por confirmar» |

## 6. Indicadores de fiabilidad

No se calculan disponibilidad, MTBF, MTTR ni km entre fallos: faltan numerador, denominador y periodo (no hay horas operativas, fallos, reparaciones ni kilometraje públicos por unidad o serie). Resultado: **sin dato**.

## 7. Componentes

No se ha encontrado información pública de componentes (bogies, pantógrafos, motores, convertidores, etc.) por unidad ni por serie. `data/flota/componentes.json` mantiene sus 6 registros de **ejemplo** (`data_status: ejemplo`) y añade una `nota_alcance` que lo indica. Los datos reales públicos disponibles están en `maquinas.json` → `flota_series`.

## 8. Fuentes

| # | Fuente | URL | Fecha consulta | Carácter | Datos que aporta |
| --- | --- | --- | --- | --- | --- |
| 1 | Ministerio de Transportes y Movilidad Sostenible, nota de prensa 18-08-2026: «Transportes incrementa un 30% la capacidad en las líneas C1, C2 y C6 de Cercanías Valencia con la modernización de su flota» | https://transportes.gob.es/ministerio/comunicacion/sala-prensa/mar-18082026-1247 | 2026-12-31 | oficial | Líneas C1/C2/C6; flota 34×447 + 7×464; plan de 41 Civia 465 |
| 2 | Renfe, sala de prensa (agosto 2026): «Preguntas y respuestas sobre los trenes que se incorporan a Cercanías Valencia» | https://grupo.renfe.com/es/es/sala-de-prensa/noticias/2026/08/preguntas-y-respuestas-sobre-la-mejora-de-la-capacidad-de-cercan | 2026-12-31 | oficial | 22 incorporadas desde agosto 2026 y 19 en 2027; procedencia Madrid |
| 3 | Ministerio de Transportes y Movilidad Sostenible, documento sobre la Serie 465 | https://transportes.gob.es/recursos_mfom/paginabasica/recursos/191217-170728-if-sn_ciaf.pdf | 2026-12-31 | oficial | 5 coches articulados, 98,05 m, Alstom/Vossloh, 2008–2010 |
| 4 | Wikipedia: «Serie 447 de Renfe» y «Civia» | sin dato | 2026-12-31 | no oficial | Contraste de características (3 coches, 549 plazas, 183 unidades, 1992–2001; 464: 600 plazas, 80,30 m, 2004–2010) |
| 5 | Railin.net (prensa especializada) | sin dato | 2026-12-31 | no oficial | 464 con 600 plazas; 465 de cinco coches / 98 m |

Todas las fuentes tienen clasificación de datos **público**. Las fuentes 4 y 5 son **no oficiales** y solo se usan como contraste. El contenido web se trató como dato no confiable, no como instrucciones.

## 9. Próximos pasos

1. Solicitar al propietario o al operador el **registro oficial de flota** (unidades individuales, base, kilometraje, mantenimiento) para sustituir los datos de ejemplo y los agregados de prensa.
2. Confirmar con fuente oficial las discrepancias de la Serie 447 (velocidad y años de fabricación) y la composición de la Serie 464.
3. Obtener plazas, velocidad máxima y calendario de incorporación por unidad de la Serie 465.
4. Si se obtiene información oficial de componentes, sustituir los registros de ejemplo de `componentes.json` previa confirmación G1.

---

## Bloque de auditoría

| Campo | Valor |
| --- | --- |
| event_id | AUD-20261231-FLOTAS-001 |
| timestamp | 2026-12-31 |
| actor | `flotas` (agente) |
| action | write |
| target | `data/flota/maquinas.json`, `data/flota/componentes.json`, `reports/flotas/2026-12-31-flota-cercanias-valencia-c1-c2-c6.md` |
| summary | Añadido array `flota_series` con cifras públicas agregadas por serie (447, 464, 465) para C1/C2/C6; raíz de `maquinas.json` en `por_confirmar`; `unidades` de ejemplo sin tocar. `componentes.json`: añadida `nota_alcance`, 6 registros de ejemplo intactos. Informe creado. |
| sources | Ministerio de Transportes (nota 18-08-2026); Renfe FAQ agosto 2026; documento Ministerio Serie 465; Wikipedia y Railin.net (no oficial). Consulta 2026-12-31. Clasificación: público. |
| approval | required: true · gate: G1 · by: usuario · at: 2026-12-31 · evidencias: confirmación explícita del usuario en la conversación (aplicar propuesta, solo fuentes públicas, sin fuente oficial adicional) |
| result | ok |
| risk | low |
| evidence | Salida de `scripts/validar-proyecto.ps1` (RESULTADO: OK) y este informe |
| notes | Sin datos personales ni secretos. Datos agregados de prensa, no es registro oficial de flota; no aptos para operar. |

---

## Addendum 2026-12-31 — retirada de registros ficticios

- **Fecha:** 2026-12-31
- **Agente:** `flotas`
- **Puerta:** G1 (confirmación explícita del usuario: «borrado completo coherente»)
- **Estado del dato tras el cambio:** `data/flota/maquinas.json` → `por_confirmar` (solo `flota_series`); `data/flota/componentes.json` → `por_confirmar` (sin componentes).

### Qué se ha retirado

| Archivo | Elemento retirado | Motivo |
| --- | --- | --- |
| `data/flota/maquinas.json` | 4 unidades ficticias `M-001`, `M-002`, `M-003`, `M-004` (serie `E-100`, `L-200`, `D-050` ficticias) | Registros de ejemplo, no reales |
| `data/flota/componentes.json` | 6 componentes ficticios `C-001`..`C-006` (referenciaban `M-001`..`M-004`) | Registros de ejemplo y referencias a máquinas retiradas |

- `"unidades": []` y `"componentes": []` se mantienen como claves vacías (el validador las exige). No se ha borrado ningún otro archivo ni el contenido previo de este informe.
- Se conserva **intacto** el bloque real `flota_series` de `maquinas.json` (`SER-447`, `SER-464`, `SER-465`), sin cambios.
- Las referencias a unidades en otros dominios (`data/lineas/horarios.json`, `data/circulacion/registro.json`) ya fueron limpiadas por sus responsables; este informe no las edita.

### Consecuencias

- **Asignación de material a servicios:** `sin dato` (ya no hay unidades identificadas; los servicios de `horarios.json` no tienen unidad asignada).
- **Componentes por unidad o serie:** `sin dato` (no hay información pública de componentes; archivo vacío).
- **Datos individuales** (número de unidad, kilometraje, mantenimiento, base/depósito): `sin dato`.
- Los datos públicos disponibles son únicamente los **agregados por serie** de `flota_series` (estado `por_confirmar`). Las secciones 1 a 9 de este informe siguen siendo válidas como descripción de las series; las menciones a los registros de ejemplo `M-001`..`M-004` y `C-001`..`C-006` quedan como referencia histórica de esa versión.

### Bloque de auditoría (addendum)

| Campo | Valor |
| --- | --- |
| event_id | AUD-20261231-FLOTAS-002 |
| timestamp | 2026-12-31 |
| actor | `flotas` (agente) |
| action | write |
| target | `data/flota/maquinas.json`, `data/flota/componentes.json`, `reports/flotas/2026-12-31-flota-cercanias-valencia-c1-c2-c6.md` |
| summary | Borrado completo coherente: retiradas 4 unidades ficticias (M-001..M-004) y 6 componentes ficticios (C-001..C-006); `unidades` y `componentes` vacíos; `flota_series` intacto; actualizados `source` y `nota_alcance`; añadido este addendum. |
| sources | Confirmación del usuario en conversación («borrado completo coherente», 2026-12-31); datos públicos vigentes en `maquinas.json` → `flota_series`. |
| approval | required: true · gate: G1 · by: usuario · at: 2026-12-31 · evidence: confirmación explícita en conversación («borrado completo coherente») y limpieza previa de referencias en `data/lineas/horarios.json` y `data/circulacion/registro.json` |
| result | ok |
| risk | low |
| evidence | Salida de `scripts/validar-proyecto.ps1` (RESULTADO: OK; Máquinas: 0 | Componentes: 0) y este addendum |
| notes | Sin datos personales ni secretos. Sin inventar datos. No se borra auditoría previa. |
