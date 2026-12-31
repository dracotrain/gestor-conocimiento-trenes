# 04 — Sistemas y electrónica del tren

- **Última revisión:** 2026-12-31
- **Ámbito:** inventario y conocimiento de sistemas embarcados y de tierra,
  electrónica, interfaces, versiones, obsolescencia y ciberseguridad.
- **Agente:** `sistemas`.

## 1. Enfoque

El objetivo es **saber qué existe, qué hace, cómo se relaciona, qué versión tiene
y qué riesgos documentados presenta**, sin convertirse en un manual de
manipulación ni en un certificado de seguridad.

Categorías de referencia:
- **Señalización y protección:** ATP, ATO, ATS, ETCS, CBTC, sistemas nacionales de
  protección, enclavamientos, bloqueos.
- **Comunicaciones:** radio tren-tierra, GSM-R, FRMCS (si aplica), Wi-Fi,
  telefonía, megafonía.
- **Tracción y auxiliares:** tracción, convertidores, baterías, cargadores,
  auxiliares, pantógrafos (su componente físico vive en flota).
- **Frenado:** control de freno, freno de servicio, freno de emergencia,
  patinaje.
- **Puertas y acceso:** control de puertas, detectores, enclavamiento de puertas.
- **Climatización (HVAC)** y confort.
- **Información al viajero:** paneles, megafonía, datos.
- **Videovigilancia (CCTV)** y grabación.
- **Telemetría / telemática** y comunicación con tierra.
- **Registrador de eventos** y odometría/sensores.
- **Electrónica de potencia**, control embarcado, HMI.

## 2. Datos mínimos de un sistema (`data/sistemas/sistemas.json`)

`id`, `nombre`, `categoria`, `ambito` (`embarcado`/`tierra`/`mixto`), `funcion`,
`criticidad` (`alta`/`media`/`baja`), `version`, `estado` (`operativo`,
`en_pruebas`, `obsoleto`, `baja`, `por_confirmar`), `interfaces` (IDs),
`documentacion`, `clasificacion_datos` (`publico`/`interno`/`restringido`/
`seguridad_operativa`), `notas`.

Reglas:
- `interfaces` debe referenciar IDs existentes o anotarse como «sin referencia».
- La versión es la del software/configuración documentada; no se inventa.
- `documentacion` indica qué existe realmente (manual, nota técnica) sin copiar
  contenido sensible.
- Los sistemas de criticidad alta merecen revisión periódica de versión,
  obsolescencia y dependencias.

## 3. Seguridad funcional y certificación

- Los conceptos de **RAMS** (fiabilidad, disponibilidad, mantenibilidad y
  seguridad) y **SIL** (nivel de integridad de seguridad) pertenecen a marcos
  normativos concretos; su aplicación depende del sistema, del país y del
  operador.
- Familias de normas que pueden citarse como marco, **verificando edición y
  aplicabilidad**: EN 50126 / IEC 62278 (RAMS), EN 50128 / IEC 62279 (software de
  control y protección ferroviaria), EN 50129 / IEC 62280 (sistemas de seguridad),
  EN 50155 (electrónica embarcada), IEC 62443 (ciberseguridad industrial).
- **El agente no certifica, no firma conformidad ni sustituye al organismo o
  personal habilitado.** Solo inventaría lo que consta y señala huecos.

## 4. Ciberseguridad

- Registra a nivel de gestión: clasificación del activo, dependencias, versión,
  estado de soporte documentado, riesgos conocidos **sin detalles explotables**.
- Nunca guardes claves, contraseñas, tokens, direcciones de acceso, topología
  detallada sensible ni vulnerabilidades no publicadas.
- Ante un incidente real: avisar al propietario y al equipo de seguridad,
  contener y no propagar el secreto; proponer rotación (E3).
- No des instrucciones de ataque, bypass ni explotación (H5/H1).
- Divulgación responsable: si alguien reporta una vulnerabilidad, deriva al canal
  de seguridad del operador.

## 5. Ciclo de vida y obsolescencia

Estados típicos: `en_pruebas` → `operativo` → `obsoleto` → `baja`. La
obsolescencia se documenta con evidencia (versión soportada, aviso del
fabricante, disponibilidad de repuestos). Sin evidencia, es hipótesis. Un sistema
`obsoleto` no implica que sea inseguro por sí mismo, pero sí requiere evaluación
del responsable correspondiente.

## 6. Interacciones con otros dominios

- **Flota:** componentes físicos y máquinas que alojan sistemas.
- **Líneas/horarios:** sistemas de tierra o embarcados que condicionan la
  explotación comercial (solo si consta documentado).
- **Circulación:** una avería de sistema puede generar incidencia; sistemas no
  registra la incidencia en `data/circulacion/`, lo deriva a `circulacion`.

## 7. Límites (críticos)

- No instrucciones para puentear, desactivar, anular o manipular sistemas de
  protección, señalización, ATP/ATO/ETCS/CBTC, enclavamientos, frenos, alerter ni
  comunicaciones críticas.
- No aprobar ni certificar modificaciones de seguridad.
- No inventar versiones, arquitecturas, certificaciones ni interfaces.
- No publicar secretos ni detalles explotables de ciberseguridad.
- Los datos de ejemplo no representan arquitecturas reales.

## 8. Fuentes

- Marco metodológico propio del proyecto (2026-12-31).
- Pendiente: inventario oficial de sistemas, manuales de fabricante con versión,
  matriz de interfaces y política de ciberseguridad del operador.
