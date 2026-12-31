# 01 — Flotas: máquinas y componentes

- **Última revisión:** 2026-12-31
- **Ámbito:** inventario y ciclo de vida de material rodante y componentes.
- **Agente:** `flotas`.

## 1. Conceptos y jerarquía

- **Máquina / unidad:** vehículo ferroviario identificable (locomotora, automotor,
  unidad múltiple, coche, vagón u otro). Tiene un identificador de flota, serie y
  estado.
- **Serie / clase:** familia de máquinas con diseño y características comunes. La
  serie no sustituye al identificador individual.
- **Componente:** elemento instalado en una máquina o intercambiable (bogie, eje
  montado, rueda, freno, pantógrafo, motor, convertidor, batería, puertas, HVAC,
  enganches, etc.). Puede tener número de serie y trazabilidad propia.
- **Sistema:** conjunto funcional (p. ej. frenado, tracción, protección). Su
  inventario detallado vive en `data/sistemas/` (agente `sistemas`); en flota se
  referencian IDs de sistema.
- **Configuración:** combinación de versiones de componentes/software y
  modificaciones aplicadas a una máquina en un momento dado.

## 2. Datos mínimos de una máquina

| Campo | Descripción | Ejemplo (ficticio) |
| --- | --- | --- |
| `id` | Identificador de flota único. | `M-001` |
| `nombre` | Nombre legible. | `Unidad ejemplo 001` |
| `tipo` | Locomotora, automotor, unidad, otro. | `automotor eléctrico` |
| `serie` | Serie o clase. | `Serie E-100 (ficticia)` |
| `anio_fabricacion` | Año si consta. | `2018` |
| `propietario`, `base` | Propiedad y depósito. | `Operador ejemplo` |
| `estado` | `operativo`, `mantenimiento`, `averiado`, `reserva`, `baja`. | `operativo` |
| `kilometraje` | Kilometraje acumulado con fecha de corte. | `412000` |
| `ultimo_mantenimiento`, `proximo_mantenimiento` | Fechas ISO. | `2026-11-15` |
| `sistemas` | IDs de sistema relacionados. | `["SIS-001"]` |
| `notas` | Estado del dato, incidencias. | — |

Si un campo no consta, no se rellena con una estimación: se marca «sin dato» o
«por confirmar» en `notas`.

## 3. Datos mínimos de un componente

`id`, `maquina_id`, `tipo`, `posicion`, `fabricante` (si consta),
`numero_serie` (si consta), `estado`, `criticidad` (`alta`/`media`/`baja`),
`horas_servicio` (si consta), `proxima_revision`, `notas`.

Reglas:
- `maquina_id` debe existir en `maquinas.json`.
- Un componente de criticidad alta debe tener próxima revisión o justificación de
  por qué no aplica.
- La criticidad es una evaluación operativa, no una certificación de seguridad;
  documéntala y revísala con el responsable de mantenimiento.

## 4. Mantenimiento

Tipos generales (adaptar a la terminología del operador):

- **Preventivo:** planificado por tiempo, kilometraje, horas o ciclos.
- **Correctivo:** tras fallo o avería.
- **Predictivo:** basado en condición/telemetría (si existe y está verificada).
- **Modificación / boletín:** cambio de configuración o campaña del fabricante.

El workspace **no** genera órdenes de trabajo ni autoriza retornos al servicio.
Cualquier propuesta de plan se marca como borrador para el taller o responsable
de mantenimiento certificado.

## 5. Indicadores de fiabilidad (con datos suficientes)

| Indicador | Fórmula | Precauciones |
| --- | --- | --- |
| Disponibilidad | horas disponibles / horas planificadas | Definir periodo, fuente de horas y qué cuenta como disponible. |
| MTBF | horas operativas / número de fallos | Indicar periodo y criterio de fallo. |
| MTTR | horas de reparación / número de reparaciones | Separar espera de repuestos si se puede. |
| Km entre fallos | km recorridos / número de fallos | Mismo periodo y flota comparable. |

Sin numerador, denominador o periodo no hay indicador: responder «sin dato».
No comparar series o periodos distintos sin advertir la limitación.

## 6. Obsolescencia y configuración

- **Obsolescencia:** se documenta con evidencia (última versión soportada, aviso
  del fabricante, antigüedad, disponibilidad de repuestos). Sin evidencia, es
  hipótesis.
- **Configuración:** registra versión de sistema/software y modificaciones cuando
  consten; no copies documentación sensible ni claves.
- **Trazabilidad:** cada cambio de estado o datos debe tener fuente y fecha.

## 7. Preguntas típicas que responde el agente

- ¿Qué máquinas están operativas, en mantenimiento o averiadas (según el archivo)?
- ¿Qué componentes críticos tienen revisión próxima o vencida?
- ¿Qué alertas de fiabilidad hay y con qué limitaciones de muestra?
- ¿Qué datos faltan para evaluar disponibilidad o MTBF?

## 8. Límites

- No inventes datos técnicos, números de serie, fechas ni especificaciones.
- No recomiendes operar fuera de mantenimiento certificado.
- No sustituyas al taller, al fabricante ni al responsable de seguridad.
- Los datos de ejemplo no sirven para decisiones reales.

## 9. Fuentes

- Marco metodológico propio del proyecto (2026-12-31).
- Pendiente: plan de mantenimiento y registro oficial de flota del operador,
  manuales de fabricante con versión. Ver `docs/kb/00-metodologia-fuentes-y-trazabilidad.md`.
