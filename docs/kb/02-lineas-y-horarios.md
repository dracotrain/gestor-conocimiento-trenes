# 02 — Líneas y horarios

- **Última revisión:** 2026-12-31
- **Ámbito:** líneas, estaciones, servicios, horarios, versiones y material.
- **Agente:** `lineas-horarios`.

## 1. Conceptos

- **Línea:** itinerario comercial identificado (origen, destino, estaciones,
  características técnicas). Puede tener ramales o variantes; si existen, se
  modelan como líneas o servicios con notas explícitas.
- **Estación / parada:** punto de origen, destino o parada intermedia. Un
  identificador de estación no debe duplicarse con variantes tipográficas.
- **Servicio:** viaje o conjunto de viajes con horario, días de circulación,
  sentido y línea. Se identifica con `S-nnn`.
- **Horario:** conjunto versionado de servicios para un periodo de validez
  (laborable, fin de semana, temporada, etc.).
- **Material asignado:** máquina/unidad prevista para un servicio; puede ser una
  sugerencia sujeta a cambios operativos.
- **Periodo de validez:** fechas o calendario en que la versión del horario es
  aplicable.
- **Versión:** identificador único del horario (p. ej. fecha + revisión). Un
  horario sin versión no se considera publicable.

## 2. Datos de una línea

`id`, `nombre`, `tipo`, `origen`, `destino`, `longitud_km`, `estaciones` (lista de
IDs o nombres), `ancho_via_mm`, `electrificacion`, `velocidad_max_kmh`, `notas`.
Si un dato técnico no consta (p. ej. ancho de vía), se omite o se marca «sin
dato»; no se deduce de otras líneas.

## 3. Datos de un servicio

`id`, `linea_id`, `sentido` (`ida`/`vuelta`), `salida` y `llegada` (HH:MM),
`dias` (códigos de día definidos en el proyecto o en `notas`), `unidad_sugerida`,
`estado` (`ejemplo`, `borrador`, `vigente`, `obsoleto`), `notas`.

Reglas de validación:
- `linea_id` debe existir en `lineas.json`.
- `llegada` posterior a `salida` en el mismo día; si cruza medianoche, indícalo en
  `notas` o usa un campo adicional acordado.
- Si `unidad_sugerida` no existe en `data/flota/maquinas.json`, anótalo como
  supuesto y avisa a `flotas`.
- Una versión `vigente` requiere fuente oficial, periodo y confirmación G2. Si no,
  se queda en `borrador` o `ejemplo`.

## 4. Versiones y conflictos

1. Cada archivo `horarios.json` declara `version` y `periodo`; si se necesita más
   de una versión histórica, se guarda como archivo adicional
   (`horarios-AAAA-MM-DD.json`) o se acuerda un esquema con el propietario.
2. Si dos fuentes o archivos discrepan, se muestran ambos con versión y fecha y se
   marca «por confirmar».
3. Nunca se sobrescribe una versión `vigente` sin confirmación G2 y sin conservar
   evidencia de la anterior.

## 5. Análisis habitual

| Análisis | Definición | Requisitos |
| --- | --- | --- |
| Intervalo / frecuencia | Tiempo entre salidas consecutivas del mismo sentido y patrón. | Horas de salida válidas y mismo periodo. |
| Tiempo de recorrido | Llegada − salida (si cruza medianoche, sumar 24 h y declararlo). | Horas válidas. |
| Ciclo de vuelta | Tiempo entre llegada y siguiente salida del mismo material. | Enlaces de material documentados. |
| Servicios por día | Conteo de servicios con `dias` aplicables. | Calendario definido. |
| Capacidad aproximada | Servicios × plazas por tren (si consta). | Plazas verificadas; no inventar. |

Declara fórmula, datos de entrada, supuestos y limitaciones. Sin datos, «sin
dato».

## 6. Publicación de horarios (G2)

Para marcar un horario como `vigente` u oficial se exige:
- fuente oficial (documento del operador/autoridad competente);
- versión y periodo de validez;
- confirmación explícita del usuario y, cuando aplique, del responsable de
  operación habilitado;
- validación con `.\scripts\validar-proyecto.ps1`;
- registro en auditoría con evidencia.

Sin ello, el horario es `ejemplo` o `borrador` y así se indica en cualquier
respuesta.

## 7. Límites

- No inventes estaciones, horarios, velocidades, tarifas ni material.
- No planifiques viajes reales con datos de ejemplo.
- No edites `data/flota/` ni `data/circulacion/`; pide a sus responsables.
- No afirmes que un horario es oficial si no consta como vigente con fuente.

## 8. Fuentes

- Marco metodológico propio del proyecto (2026-12-31).
- Pendiente: libro de horarios oficial, documento de líneas y estaciones del
  operador o administrador de infraestructura, con versión y fecha.
