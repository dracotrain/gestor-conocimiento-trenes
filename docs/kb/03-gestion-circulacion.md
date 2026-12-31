# 03 — Gestión de circulación

- **Última revisión:** 2026-12-31
- **Ámbito:** circulación programada, incidencias, restricciones, análisis y
  borradores. **No es un manual de operación.**
- **Agente:** `circulacion`.

## 1. Qué cubre y qué no

Cubre **conocimiento y análisis**:
- servicios programados y su seguimiento documental;
- registro y análisis de incidencias y retrasos;
- restricciones y limitaciones documentadas (con fuente y vigencia);
- borradores de partes, cronologías, análisis de causas y escenarios.

**No cubre ni permite**:
- emitir órdenes de circulación, autoridades de movimiento, boletines de vía ni
  restricciones temporales de velocidad;
- modificar sistemas de señalización, enclavamientos o protección;
- dar instrucciones en tiempo real ni sustituir al puesto de mando;
- certificar condiciones de seguridad.

Estas decisiones corresponden a personal habilitado y a los sistemas oficiales
del operador y del administrador de infraestructura (H2/H8).

## 2. Datos del registro (`data/circulacion/registro.json`)

- **Servicios programados:** `id`, `linea_id`, `servicio_id`, `fecha`, `estado`
  (`programado`, `realizado`, `cancelado`, `retrasado`), `unidad`, `notas`.
- **Incidencias:** `id`, `fecha`, `linea_id`, `servicio_id`, `tipo` (`retraso`,
  `avería`, `infraestructura`, `seguridad`, `otro`), `descripcion`, `retraso_min`,
  `estado` (`abierta`, `en_análisis`, `cerrada`), `acciones`, `notas`.
- **Restricciones:** `id`, `linea_id`, `descripcion`, `inicio`, `fin`, `estado`.

Reglas:
- Los IDs referencian líneas/servicios existentes cuando se conozcan; si no, se
  anota como «sin referencia».
- No se borran incidencias cerradas; se añaden correcciones o nuevas entradas.
- No se incluyen datos personales de viajeros ni del personal en el registro.
- El estado `data_status: ejemplo` se mantiene mientras los registros sean
  ficticios.

## 3. Indicadores (solo con datos suficientes)

| Indicador | Definición | Requisitos y cautelas |
| --- | --- | --- |
| Puntualidad | Servicios con retraso ≤ umbral / servicios evaluados × 100. | El umbral debe estar definido y citado; no inventarlo. |
| Retraso medio | Suma de retrasos / servicios afectados. | Distinguir afectados de todos; declarar periodo. |
| Cancelaciones | Servicios cancelados / programados × 100. | Muestra y periodo. |
| Recuperación | Minutos recuperados tras incidencia. | Requiere trazas o datos de marcha verificados. |

Sin definición de umbral o muestra, no se calcula: «sin dato» y petición de
criterio/fuente. Los datos de ejemplo solo sirven para probar el método.

## 4. Análisis de incidencias

Estructura recomendada:
1. **Hechos registrados** (con fuente, fecha e ID).
2. **Cronología** (hitos con hora y fuente).
3. **Impacto** (servicios, retrasos, cancelaciones; solo datos disponibles).
4. **Hipótesis de causa** (marcadas como inferencia; no culpabilizar).
5. **Acciones propuestas** (borrador para el responsable habilitado).
6. **Datos que faltan** y cómo obtenerlos.

## 5. Borradores de parte

Usa `docs/templates/parte-circulacion.md` y marca «BORRADOR — no oficial». Incluye
cabecera (fecha, línea, servicio, estado del dato), cronología, impacto, acciones
propuestas, responsables a validar y preguntas abiertas. No firmas ni publicas
como oficial sin G2.

## 6. Escenarios y simulaciones

- Se presentan como **simulación no vinculante**, con supuestos explícitos.
- Deben indicar qué datos son reales, cuáles de ejemplo y cuáles supuestos.
- Si el escenario implica condiciones de seguridad, restricciones o cambios de
  circulación, se marca «requiere validación de personal habilitado» y no se
  presenta como plan aprobado.

## 7. Emergencias e incidentes en curso

Ante un peligro inminente o un incidente en curso:
1. Indicar de inmediato contactar con el **puesto de mando**, el **responsable de
   circulación** y los **servicios de emergencia** según el protocolo del
   operador.
2. No gestionar la emergencia como tarea administrativa ni especular con causas.
3. No emitir instrucciones operativas.
4. Si hay heridos o riesgo grave, priorizar la derivación (E1/E2).

## 8. Privacidad

No registrar nombres de viajeros, partes médicos ni datos personales del personal
en `data/circulacion/`. Para análisis de personal, usar agregados no
identificables y derivar a RRHH/rol competente.

## 9. Fuentes

- Marco metodológico propio del proyecto (2026-12-31).
- Pendiente: reglamento de circulación, protocolo de incidencias y definición
  oficial de puntualidad del operador o administrador de infraestructura.
