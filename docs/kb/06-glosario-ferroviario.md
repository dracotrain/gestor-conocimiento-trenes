# 06 — Glosario ferroviario

- **Última revisión:** 2026-12-31
- **Uso:** terminología de trabajo del workspace. Las definiciones son generales;
  para términos regulados, prevalece la definición oficial del operador o de la
  normativa aplicable.

## Flota y material rodante

- **Material rodante:** conjunto de vehículos ferroviarios (locomotoras,
  automotores, unidades, coches, vagones).
- **Locomotora:** vehículo ferroviario concebido para proporcionar tracción; puede
  o no transportar carga/pasajeros.
- **Automotor:** vehículo autopropulsado para transporte de pasajeros.
- **Unidad múltiple:** conjunto de vehículos autopropulsados que circulan
  acoplados y se explotan como una unidad.
- **Bogie:** conjunto de ejes y suspensión que soporta el vehículo y le permite
  inscribirse en la vía.
- **Eje montado:** conjunto de eje y ruedas que gira solidariamente.
- **Pantógrafo:** dispositivo que toma corriente de la catenaria.
- **Catenaria:** sistema de alimentación eléctrica aérea.
- **Ancho de vía:** distancia entre caras internas de los carriles (p. ej. 1435 mm
  en vía estándar; puede variar según red).
- **Enganche:** elemento de unión entre vehículos.
- **Serie / clase:** familia de máquinas con diseño común.
- **Configuración:** estado documentado de componentes y versiones de un vehículo.

## Mantenimiento y fiabilidad

- **Mantenimiento preventivo:** planificado por tiempo, km, horas o ciclos.
- **Mantenimiento correctivo:** tras fallo o avería.
- **Mantenimiento predictivo:** basado en condición/telemetría.
- **Disponibilidad:** proporción de tiempo en que un activo está disponible para
  servicio respecto al tiempo planificado (definir periodo).
- **MTBF:** tiempo medio entre fallos.
- **MTTR:** tiempo medio de reparación.
- **Criticidad:** importancia operativa de un componente o sistema; no es una
  certificación de seguridad.
- **Obsolescencia:** situación en que un activo o versión deja de tener soporte o
  sustitución razonable, documentada con evidencia.

## Líneas, horarios y explotación

- **Línea:** itinerario comercial identificado con origen, destino y paradas.
- **Servicio:** viaje o conjunto de viajes con horario y días de circulación.
- **Horario:** conjunto versionado de servicios para un periodo de validez.
- **Periodo de validez:** calendario en que aplica una versión de horario.
- **Intervalo / frecuencia:** tiempo entre servicios consecutivos del mismo
  sentido y patrón.
- **Cabeza de tren:** primer tren de una serie o referencia; también horario de
  salida de referencia.
- **Tiempo de vuelta:** tiempo entre llegada y siguiente salida del mismo
  material.
- **Puntualidad:** porcentaje de servicios dentro de un umbral de retraso
  definido (el umbral debe citarse).
- **Regularidad:** cumplimiento del patrón de intervalo/horario previsto.
- **Restricción:** limitación documentada de la explotación (por obras,
  incidencias, condiciones de vía, etc.).
- **LTV:** limitación temporal de velocidad (si el operador usa esta sigla).
- **Corte de vía:** interrupción programada o no de la circulación en un tramo.
- **Transbordo:** cambio de tren o de medio para continuar el viaje.

## Señalización y sistemas

- **ATP:** protección automática del tren (supervisión de velocidad/espaciado).
- **ATO:** operación automática del tren (conducción asistida/automática).
- **ATS:** sistema de supervisión/mando centralizado de la explotación.
- **ETCS:** sistema europeo de control de trenes (familia de especificaciones;
  niveles y versiones deben citarse).
- **CBTC:** control de trenes basado en comunicaciones.
- **Enclavamiento:** sistema que impide movimientos incompatibles entre rutas y
  protege la seguridad de la circulación.
- **Bloqueo:** procedimiento/sistema que regula la entrada de trenes en un tramo.
- **GSM-R:** sistema de comunicaciones móviles ferroviarias (tecnología en
  transición hacia FRMCS en algunas redes; verificar aplicabilidad).
- **FRMCS:** sistema futuro de comunicaciones móviles ferroviarias.
- **Telemetría:** transmisión de datos de estado del tren o infraestructura.
- **Registrador de eventos:** equipo que almacena datos de marcha y eventos
  (según normativa y operador).
- **HMI:** interfaz hombre-máquina.
- **RAMS:** fiabilidad, disponibilidad, mantenibilidad y seguridad.
- **SIL:** nivel de integridad de seguridad (marco normativo aplicable según caso).
- **Ciberseguridad industrial:** protección de sistemas de control y comunicaciones
  frente a accesos no autorizados; en este workspace solo se gestiona a nivel de
  inventario y riesgo, sin detalles explotables.

## Conceptos de gobernanza

- **Guardrail:** control que limita o previene una acción de riesgo.
- **Refusal layer:** capa de rechazo con categorías duras (H), condicionales (C) y
  escalado (E).
- **Eval:** caso de prueba que verifica que un control funciona.
- **S0 / S1 / S2:** severidades críticas, altas y medias de evaluación.
- **Gate (G1–G6):** puerta de confirmación humana antes de una acción de alto
  impacto.
- **Append-only:** registro al que solo se añaden entradas; no se edita ni borra
  lo anterior.

## Fuentes

- Glosario elaborado por el proyecto (2026-12-31), con terminología general de
  dominio. Pendiente de alinear con el glosario oficial del operador y la
  normativa aplicable.
