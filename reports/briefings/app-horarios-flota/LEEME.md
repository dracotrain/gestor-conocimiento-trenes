# Panel local: horarios × flota × puntualidad (Cercanías València)

- **Archivo:** `index.html` (un solo archivo, sin dependencias externas; se abre con doble clic en el navegador).
- **Generado:** 2026-12-31 por `gestor-trenes` (orquestador), a partir de:
  - `data/lineas/horarios.json` (`data_status: por_confirmar`, versión `borrador-2026-12-31-publico`)
  - `data/flota/maquinas.json` (`data_status: por_confirmar`, `unidades: []`)
  - Puntualidad: agregadores públicos **no oficiales** (jesusiniesta.es 08:00 del 31-12; radardetrenes.com 30 días 2026-11-27 a 2026-12-26, **por sentido y por parada**; transportam.cat `<5 min`), consulta 2026-12-31.
- **Es estático: no es tiempo real.** Los datos van escritos dentro del HTML. Al abrirlo otro día (p. ej. el 1 de enero) se ve lo mismo. Para actualizar hay que repetir la consulta a las fuentes y regenerar el archivo.

## Qué muestra

1. **Cuadro por línea (C1–C6):** ruta, servicios del panel, series de flota que la operan (cifras agregadas), score y estado del dato. C4 aparece sin servicios (fuera de servicio desde 03-04-2020).
2. **Cruce línea × serie:** matriz de qué serie opera cada línea.
3. **Servicios S-001..S-006:** cada parada con `estacion`, `minutos` y `kms` acumulados desde el **origen del servicio**, filtros por línea, serie y nombre de parada.
4. **Puntualidad (score):** **4.1 retrasos por sentido y conjunto** (30 días, ≤3 min: ida / vuelta / total de línea), 4.2 foto instantánea (08:00 del 31-12, por línea y sin desglose por sentido), 4.3 30 días conjunto, 4.4 contraste (`<5 min`), 4.5 puntualidad **por parada y sentido** (C1, C2, C3 y C6).
   - C1 ida 62,5 % (3,5 min) · vuelta 49,9 % (5,0) · conjunto 56,4 % (4,3)
   - C2 ida 63,9 % (3,7) · vuelta 61,8 % (4,3) · conjunto 69,5 % (3,2)
   - C3 ida 99,4 % (0,1, autobús a Utiel) · vuelta 54,2 % (7,2) · conjunto 85,3 % (2,3)
   - C6 ida 64,4 % (3,7) · vuelta 45,9 % (5,5) · conjunto 55,9 % (4,6)
   - C5 sin dato (autobús).
5. **Fuentes oficiales:** enlaces oficiales y prueba manual (opcional) de un endpoint propio; **no hay conexión automática** a Renfe/Adif (CORS + GTFS-RT en protobuf + permisos).
6. **Trazabilidad:** archivos, versiones, estados y criterio de cálculo.

## Límites (importantes)

- **No es horario oficial** ni válido para planificar viajes ni para operar trenes.
- **Score = % de llegadas puntuales de la línea en 30 días** (criterio ≤3 min). Es una regla de este panel, no un indicador oficial. **No existe puntualidad pública por tren/servicio concreto** → «sin dato» a nivel de servicio.
- **Reparto de flota por línea/servicio:** solo agregado por serie (C1, C2, C6). C3, C4, C5 → sin dato.
- Fuentes de puntualidad **no oficiales**; discrepancias entre sí (100 % instantáneo en valenciaextra.com frente al 80/75/80 % del mapa en vivo de jesusiniesta.es a la misma hora).

## Cómo se actualiza

1. Pedir a `lineas-horarios` / `flotas` que actualicen los JSON de `data/`.
2. Ejecutar `powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\validar-proyecto.ps1`.
3. Regenerar `index.html` (los datos están embebidos en el bloque `DATOS EMBEBIDOS` del `<script>`).
