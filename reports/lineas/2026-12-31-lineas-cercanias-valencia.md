# Líneas y horarios de Cercanías de València (C1–C6) — sustitución de datos de ejemplo

> **DATOS PÚBLICOS NO OFICIALES – POR CONFIRMAR**
> Este documento y los JSON asociados sustituyen los datos ficticios L-01..L-03 y
> S-001..S-005 por datos públicos **no oficiales** consultados el 2026-12-31 en
> Wikipedia y agregadores que reproducen GTFS/GTFS-RT de Renfe. **No son documento
> oficial del operador ni del administrador de infraestructura, no están verificados
> y no son válidos para planificar viajes ni para operación.** Estado: `por_confirmar`.

- **Fecha:** 2026-12-31
- **Agente:** `lineas-horarios`
- **Puerta:** G1 (autorización del usuario el 2026-12-31 para sustituir los datos ficticios)
- **Alcance:** `data/lineas/lineas.json` y `data/lineas/horarios.json`
- **Estado de los datos:** `por_confirmar` (líneas) y `borrador` por servicio (horarios)
- **Versión del horario:** `borrador-2026-12-31-publico`

## 1. Qué se ha sustituido

| Archivo | Antes | Ahora |
| --- | --- | --- |
| `data/lineas/lineas.json` | 3 líneas ficticias `L-01`, `L-02`, `L-03` (`data_status: ejemplo`) | 6 líneas reales de Cercanías de València `C1`–`C6` (`data_status: por_confirmar`) con todas sus estaciones |
| `data/lineas/horarios.json` | 5 servicios ficticios `S-001`..`S-005` sobre `L-01`..`L-03` | 6 servicios de muestra `S-001`..`S-006` sobre `C1`, `C2`, `C3` (×2), `C5`, `C6`, con paradas y horas; `estado: borrador`. El 2026-12-31 se sustituye `hora` en cada parada por `minutos` y `kms` desde la primera parada del servicio y se añade `origen` a cada servicio (ver sección 4) |

No se ha editado `data/circulacion/`, `data/flota/`, `data/sistemas/`, `docs/kb/` ni
`governance/`. Las referencias a `L-01`..`L-03` y `S-001`..`S-005` que pueda haber en
`data/circulacion/registro.json` quedan fuera del ámbito de este especialista y debe
corregirlas `circulacion`.

## 2. Tabla de líneas

Fuente: Wikipedia (artículos de cada línea y de Cercanías Valencia) y agregadores
GTFS/GTFS-RT; consulta 2026-12-31; **no oficial**; estado `por_confirmar`.

| ID | Nombre | Origen → destino | Longitud (km) | Ancho (mm) | Electrificación | Vmáx (km/h) | Nº estaciones | Estado |
| --- | --- | --- | ---: | ---: | --- | --- | ---: | --- |
| C1 | C-1 València Nord – Gandia (Platja i Grau de Gandia) | València-Estació del Nord → Gandia / Platja i Grau de Gandia | 63 | 1668 | 3 kV CC | sin dato | 14 | por_confirmar (servicio activo con obras/DANA reabiertas) |
| C2 | C-2 València Nord – Xàtiva – Moixent | València-Estació del Nord → Moixent | 84 | 1668 | 3 kV CC | sin dato | 17 | por_confirmar (tramo a Moixent por autobús) |
| C3 | C-3 València Nord – Buñol – Utiel | València-Estació del Nord → Utiel | 85 | 1668 | no electrificada | sin dato | 16 | por_confirmar (cortada por DANA; cabecera La Font de Sant Lluís) |
| C4 | C-4 València Sant Isidre – Xirivella-l'Alter | València-Sant Isidre → Xirivella-l'Alter | 2 | 1668 | sin dato | sin dato | 2 | fuera_de_servicio (desde 03-04-2020) |
| C5 | C-5 València Nord – Sagunto – Caudiel | València-Estació del Nord → Caudiel | 90 | 1668 | no electrificada (electrificada solo Valencia–Sagunto) | sin dato | 16 | por_confirmar (tramo Sagunto–Caudiel suspendido) |
| C6 | C-6 València Nord – Castelló de la Plana | València-Estació del Nord → Castelló de la Plana | 77 | 1668 | 3 kV CC | 120 | 19 | por_confirmar (servicio activo) |

### Discrepancias entre fuentes (por confirmar, no resueltas)

- **C1:** 63 km / 14 estaciones en la fuente principal; otra tabla de la red da 62 km
  y 13 estaciones.
- **C2:** 84 km en la fuente principal; otras fuentes dan 81,03 km (infobox) u 80 km
  (tabla de red).
- **C3:** 85 km/16 paradas en la fuente principal; otra tabla de la red da 84 km.
  La estación «Venta Mina» aparece como «Venta Mina-Siete Aguas» en algunas fuentes.
- **C5:** 16 estaciones (datos de Renfe) frente a 14 en Wikipedia y otras fuentes (sin
  Albuixech ni El Puig); otra tabla de la red da 72 km y 13 estaciones.
- **C6:** 77 km València–Castelló (19 estaciones). El infobox de Wikipedia da 151 km,
  que incluye la prolongación Castelló–Vinaròs (línea ER02); 12 trenes diarios
  continúan hasta Vinaròs (Benicàssim, Orpesa, Torreblanca, Alcalà de Xivert,
  Benicarló-Peñíscola, Vinaròs), no incluidas en `estaciones`.
- **Electrificación C4:** sin dato. **Velocidad máxima:** sin dato en C1–C5; solo C6
  (120 km/h según Wikipedia, no oficial).

## 3. Estaciones por línea (orden)

### C1 — 14 estaciones
València-Estació del Nord · Alfafar-Benetússer · Massanassa · Catarroja · Albal ·
Silla · El Romaní · Sollana · Sueca · Cullera · Tavernes de la Valldigna · Xeraco ·
Gandia · Platja i Grau de Gandia.

### C2 — 17 estaciones
València-Estació del Nord · Alfafar-Benetússer · Massanassa · Catarroja · Albal ·
Silla · Benifaió-Almussafes · Algemesí · Alzira · Carcaixent · La Pobla Llarga ·
Lenova-Manuel · Xàtiva · L'Alcúdia de Crespins · Montesa · Vallada · Moixent.

### C3 — 16 paradas
València-Estació del Nord · València-La Font de Sant Lluís · València-Sant Isidre ·
Xirivella-Alqueries · Aldaia · Loriguilla-Reva · Circuit Ricardo Tormo · Cheste ·
Chiva · Buñol · Venta Mina · Siete Aguas · El Rebollar · Requena ·
San Antonio de Requena · Utiel.

### C4 — 2 estaciones (fuera de servicio)
València-Sant Isidre · Xirivella-l'Alter.

### C5 — 16 estaciones
València-Estació del Nord · València-La Font de Sant Lluís · València-Cabanyal ·
Albuixech · El Puig · Puçol · Sagunt · Gilet · Estivella-Albalat dels Tarongers ·
Algimia-Ciudad · Soneja · Segorbe-Ciudad · Segorbe-Arrabal · Navajas · Jérica-Viver ·
Caudiel.

### C6 — 19 estaciones
València-Estació del Nord · València-La Font de Sant Lluís · València-Cabanyal ·
Roca-Cúper · Albuixech · Massalfassar · El Puig · Puçol · Sagunt · Les Valls ·
Almenara · La Llosa · Xilxes · Moncofa · Nules-La Vilavella ·
Borriana-Les Alqueries · Vila-real · Almassora · Castelló de la Plana.

## 4. Itinerarios: minutos y kilómetros acumulados

> **DATOS PÚBLICOS NO OFICIALES – POR CONFIRMAR.** Minutos calculados a partir de
> horas de agregadores GTFS y kilómetros a partir de PK de esquemas de Wikipedia (no
> oficiales). No válidos para planificar viajes ni para operación.

### 4.1 Criterio de cálculo

- **`minutos`** = diferencia entre la hora de la parada y la hora de la **primera parada
  del servicio** (origen del servicio, que no siempre es València-Estació del Nord:
  S-003 parte de València-La Font de Sant Lluís, S-004 de Utiel y S-005 de Puçol).
  Fórmula: `minutos = hora_parada − hora_origen` (en minutos, mismo día).
- **`kms`** = kilometraje acumulado desde la primera parada = `PK(estación) −
  PK(primera parada)`. Los PK proceden de esquemas públicos **no oficiales** de
  Wikipedia (artículos de las líneas C-1, C-2, C-3, C-5 y C-6, artículos de estación
  y artículo de la línea Valencia-Tarragona / línea 600), consulta 2026-12-31.
- Decimales con **punto** en el JSON (en las tablas de PK de este informe se usan comas,
  como en la fuente). Se conservan una o dos cifras significativas tal cual figuran en
  la fuente.
- **`"sin dato"`** cuando la fuente no da hora para esa parada (S-003:
  Xirivella-Alqueries, Circuit Ricardo Tormo y Cheste). En esos casos sí se indica el
  `kms`, porque el PK de la estación sí consta.
- **`origen`**: campo nuevo en cada servicio con el nombre de su primera parada, para
  dejar explícito desde dónde se cuentan minutos y kms.
- Las paradas ya **no** llevan campo `hora`: las horas de salida y llegada del servicio
  quedan en `salida`/`llegada` y en los encabezados de cada servicio.
- **C4** (fuera de servicio) no tiene servicios.
- La longitud total en kms de cada recorrido es el `kms` de la última parada; el tiempo
  total es el `minutos` de la última parada. Son **inferencias** derivadas de los
  datos anteriores, con los supuestos declarados.

### 4.2 Puntos kilométricos (PK) por línea

Fuente: esquemas de Wikipedia (artículos de línea, de estación y de la línea
Valencia-Tarragona / línea 600), consulta 2026-12-31; **no oficial**; estado
`por_confirmar`. PK en km; se muestran con coma como en la fuente.

**C1 — esquema Wikipedia C-1**

| Estación | PK (km) |
| --- | ---: |
| València-Estació del Nord | 0 |
| Alfafar-Benetússer | 5,11 |
| Massanassa | 6,64 |
| Catarroja | 7,66 |
| Albal | 8,51 |
| Silla | 12,2 (otras tablas: 12,12) |
| El Romaní | 18,92 |
| Sollana | 21,96 |
| Sueca | 32,12 |
| Cullera | 37,28 |
| Tavernes de la Valldigna | 49,1 |
| Xeraco | 55,61 |
| Gandia | 62,92 |
| Platja i Grau de Gandia | sin dato (apeadero en ramal de ~3 km desde Gandía, pk 2,5 del ramal Gandía-Puerto) |

**C2 — esquema Wikipedia C-2**

| Estación | PK (km) |
| --- | ---: |
| València-Estació del Nord | 0 |
| Alfafar-Benetússer | 5,11 |
| Massanassa | 6,64 |
| Catarroja | 7,66 |
| Albal | 8,51 |
| Silla | 12,12 |
| Benifaió-Almussafes | 21,02 |
| Algemesí | 31,22 |
| Alzira | 35,72 |
| Carcaixent | 39,32 |
| La Pobla Llarga | 43,72 |
| Ènova-Manuel (Lenova-Manuel) | 48,42 |
| Xàtiva | 55,62 (esquema es: 55,52) |
| L'Alcúdia de Crespins | 66,02 |
| Montesa | 71,82 |
| Vallada | 77,92 |
| Moixent | 84,82 |

**C3 — esquema Wikipedia C-3**

| Estación | PK (km) |
| --- | ---: |
| València-Estació del Nord | 0 |
| València-La Font de Sant Lluís | 3,8 |
| València-Sant Isidre | 7,21 |
| Xirivella-Alqueries | 9,41 |
| Aldaia | 12,53 |
| Loriguilla-Reva | 22,03 |
| Circuit Ricardo Tormo | 27,33 |
| Cheste | 33,23 |
| Chiva | 41,83 |
| Buñol | 49,53 |
| Venta Mina | 59,83 |
| Siete Aguas | 62,63 |
| El Rebollar | 73,03 |
| Requena | 79,97 |
| San Antonio de Requena | 85,23 |
| Utiel | 92,53 |

**C5 — esquema Wikipedia C-5**

| Estación | PK (km) |
| --- | ---: |
| València-Estació del Nord | 0 |
| Puçol | 22,11 (línea Valencia-Tarragona: 22,5) |
| Sagunt | 29,24 |
| Gilet | 33,84 |
| Estivella-Albalat dels Tarongers | 37,74 |
| Algimia-Ciudad | 43,24 |
| Soneja | 53,01 |
| Segorbe-Ciudad | 60,45 |
| Segorbe-Arrabal | 62,25 |
| Navajas | 65,8 |
| Jérica-Viver | 73,9 |
| Caudiel | 80,7 |

**C6 — PK clásicos de la línea Valencia-Tarragona (línea 600)**

| Estación | PK (km) |
| --- | ---: |
| València-Estació del Nord | 0 |
| València-La Font de Sant Lluís | 3,8 |
| València-Cabanyal | 5,4 |
| Roca-Cúper | 11,9 |
| Albuixech | 13,7 |
| Massalfassar | 15,2 |
| El Puig | 18,8 |
| Puçol | 22,5 |
| Sagunt | 29,2 |
| Les Valls | 34,8 |
| Almenara | 38,9 |
| La Llosa | 41 |
| Xilxes | 43 |
| Moncofa | 47,9 |
| Nules-La Vilavella | 51,6 |
| Borriana-Les Alqueries | 58 |
| Vila-real | 62,2 |
| Almassora | 65,1 |
| Castelló de la Plana | 69,2 |

### 4.3 Itinerarios por servicio (minutos y kms desde el origen)

Muestra de un servicio por línea, consultada el 2026-12-31 en agregadores públicos que
reproducen GTFS/GTFS-RT de Renfe. **No oficial; no válida para planificar viajes.**
Días: L, M, X, J, V = laborables; S, D = sábado y domingo. `minutos` y `kms` se cuentan
desde la **primera parada** del servicio (campo `origen` en `horarios.json`).

### S-001 — C1, tren 24223, València Nord → Gandia (ida, laborables, 10:51–12:00, 1 h 09 min)
Origen del cálculo: **València-Estació del Nord**.

| Estación | Minutos | kms |
| --- | ---: | ---: |
| València-Estació del Nord | 0 | 0 |
| Alfafar-Benetússer | 8 | 5.11 |
| Massanassa | 11 | 6.64 |
| Catarroja | 13 | 7.66 |
| Albal | 15 | 8.51 |
| Silla | 19 | 12.2 |
| El Romaní | 25 | 18.92 |
| Sollana | 29 | 21.96 |
| Sueca | 37 | 32.12 |
| Cullera | 42 | 37.28 |
| Tavernes de la Valldigna | 53 | 49.1 |
| Xeraco | 59 | 55.61 |
| Gandia | 69 | 62.92 |

Notas: otros trenes de la C1 no paran en Albal ni en El Romaní; algunos se quedan en
Cullera; 3 servicios continúan a Platja i Grau de Gandia (sin dato de hora). Otra
fuente da Cullera 11:34. Fuente: mapadetrenes.com y trenfiable.es (GTFS de Renfe),
consulta 2026-12-31; no oficial.

### S-002 — C2, tren 24001, València Nord → L'Alcúdia de Crespins (ida, laborables, 05:35–06:45, 1 h 10 min)
Origen del cálculo: **València-Estació del Nord**.

| Estación | Minutos | kms |
| --- | ---: | ---: |
| València-Estació del Nord | 0 | 0 |
| Alfafar-Benetússer | 8 | 5.11 |
| Massanassa | 11 | 6.64 |
| Catarroja | 13 | 7.66 |
| Silla | 17 | 12.12 |
| Benifaió-Almussafes | 24 | 21.02 |
| Algemesí | 32 | 31.22 |
| Alzira | 37 | 35.72 |
| Carcaixent | 40 | 39.32 |
| La Pobla Llarga | 44 | 43.72 |
| Lenova-Manuel | 49 | 48.42 |
| Xàtiva | 58 | 55.62 |
| L'Alcúdia de Crespins | 70 | 66.02 |

Notas: no efectúa parada en Albal; finaliza en L'Alcúdia de Crespins; no llega a
Montesa, Vallada ni Moixent (tramo cubierto con autobús por obras). Otras fuentes del
mismo tren dan Carcaixent 06:15, Xàtiva 06:33. Fuente: mapadetrenes.com y
trenfiable.es (GTFS de Renfe), consulta 2026-12-31; no oficial.

### S-003 — C3, tren València-La Font de Sant Lluís → Buñol (ida, laborables, 08:05–09:04)
Origen del cálculo: **València-La Font de Sant Lluís** (no València Nord). `kms` contados
desde el PK 3,8 de La Font de Sant Lluís.

| Estación | Minutos | kms |
| --- | ---: | ---: |
| València-La Font de Sant Lluís | 0 | 0 |
| València-Sant Isidre | 6 | 3.41 |
| Xirivella-Alqueries | sin dato | 5.61 |
| Aldaia | 15 | 8.73 |
| Loriguilla-Reva | 23 | 18.23 |
| Circuit Ricardo Tormo | sin dato | 23.53 |
| Cheste | sin dato | 29.43 |
| Chiva | 45 | 38.03 |
| Buñol | 59 | 45.73 |

Notas: cabecera actual **València-La Font de Sant Lluís** (no València Nord) desde el
30-11-2026 (obras). Para viajar desde València Nord: autobús lanzadera Sant Isidre–Font
de Sant Lluís o transbordo con C6/metro. No llega a las estaciones de Buñol a Utiel
(autobús). Horas de Xirivella-Alqueries, Circuit Ricardo Tormo y Cheste no disponibles
para este tren. Fuente: trentribe.com (GTFS de Renfe), consulta 2026-12-31; no oficial.

### S-004 — C3, autobús 80015 Utiel → Buñol (vuelta, laborables, 05:30–06:30, plan alternativo)
Origen del cálculo: **Utiel**. `kms` contados desde el PK 92,53 de Utiel (PK de Wikipedia
C-3; ver discrepancias en 4.4). Servicio por carretera: los kms son los del trazado
ferroviario, no una medición de carretera.

| Estación | Minutos | kms |
| --- | ---: | ---: |
| Utiel | 0 | 0 |
| San Antonio de Requena | 11 | 7.3 |
| Requena | 22 | 12.56 |
| El Rebollar | 33 | 19.5 |
| Siete Aguas | 44 | 29.9 |
| Buñol | 60 | 43 |

Notas: servicio por carretera que sustituye al tren entre Utiel y Buñol (obras/DANA).
Desde Buñol se enlaza con el tren a València. Estación «Venta Mina» sin hora
disponible. Fuente: trentribe.com (GTFS de Renfe), consulta 2026-12-31; no oficial.

### S-005 — C5, autobús Puçol → Caudiel (ida, sábados y domingos, 08:20–09:36, 1 h 16 min, plan alternativo)
Origen del cálculo: **Puçol** (no València Nord). `kms` contados desde el PK 22,11 de
Puçol según el esquema de la C-5. Servicio por carretera: los kms son los del trazado
ferroviario.

| Estación | Minutos | kms |
| --- | ---: | ---: |
| Puçol | 0 | 0 |
| Sagunt | 9 | 7.13 |
| Gilet | 16 | 11.73 |
| Estivella-Albalat dels Tarongers | 22 | 15.63 |
| Algimia-Ciudad | 31 | 21.13 |
| Soneja | 42 | 30.9 |
| Segorbe-Ciudad | 50 | 38.34 |
| Segorbe-Arrabal | 54 | 40.14 |
| Navajas | 59 | 43.69 |
| Jérica-Viver | 69 | 51.79 |
| Caudiel | 76 | 58.59 |

Notas: tramo Sagunto–Caudiel suspendido desde el 17-02-2025 por obras; el servicio se
presta por autobús con el mismo número de línea. Laborables: Puçol 07:27 → Caudiel
08:43. Entre semana la C5 no llega a València: enlace en Puçol o Sagunt con la C6. Sin
dato de los tramos València Nord–Puçol en la C5. Fuente: horariosvlc.es y
trentribe.com (GTFS de Renfe), consulta 2026-12-31; no oficial.

### S-006 — C6, tren 24322, València Nord → Castelló de la Plana (ida, laborables, 11:10–12:43, 1 h 33 min, 17 paradas intermedias)
Origen del cálculo: **València-Estació del Nord**. `kms` con los PK clásicos de la línea
Valencia-Tarragona (línea 600); ver discrepancias en 4.4.

| Estación | Minutos | kms |
| --- | ---: | ---: |
| València-Estació del Nord | 0 | 0 |
| València-La Font de Sant Lluís | 7 | 3.8 |
| València-Cabanyal | 13 | 5.4 |
| Roca-Cúper | 19 | 11.9 |
| Albuixech | 22 | 13.7 |
| Massalfassar | 25 | 15.2 |
| El Puig | 30 | 18.8 |
| Puçol | 35 | 22.5 |
| Sagunt | 41 | 29.2 |
| Les Valls | 47 | 34.8 |
| Almenara | 52 | 38.9 |
| La Llosa | 55 | 41 |
| Xilxes | 58 | 43 |
| Moncofa | 63 | 47.9 |
| Nules-La Vilavella | 68 | 51.6 |
| Borriana-Les Alqueries | 73 | 58 |
| Vila-real | 77 | 62.2 |
| Almassora | 81 | 65.1 |
| Castelló de la Plana | 93 | 69.2 |

Notas: tren 24322 de los datos GTFS de Renfe. Otros trenes de la C6 son semidirectos y
no paran en todas las estaciones; entre 12 y 17 paradas intermedias según el tren. 12
trenes diarios continúan hasta Vinaròs (fuera de las estaciones listadas). Fuente:
mapadetrenes.com y trenfiable.es (GTFS de Renfe), consulta 2026-12-31; no oficial.

### 4.4 Discrepancias de kilometraje (por confirmar, no resueltas)

Fuente: esquemas de Wikipedia (consulta 2026-12-31), **no oficial**. Se muestran ambos
valores y no se elige en silencio.

- **C1 / C2 — Silla:** el esquema de la C-1 da 12,2 km y otras tablas 12,12 km. En S-001
  se usa 12,2 y en S-002 se usa 12,12 (cada servicio sigue el esquema de su línea), así
  que los kms de Silla no coinciden exactamente entre S-001 y S-002.
- **C2 — Xàtiva:** 55,62 km según el esquema de la C-2 frente a 55,52 km en el esquema
  `es`. Se usa 55,62.
- **C2 — Montesa, Vallada y Moixent:** PK 71,82 / 77,92 / 84,82; S-002 no para en ellas y
  se recogen solo en las notas del servicio.
- **C1 — Platja i Grau de Gandia:** sin PK propio; apeadero en un ramal de ~3 km desde
  Gandía (pk 2,5 del ramal Gandía-Puerto). No se le asigna `kms`.
- **C3 — Utiel:** PK 92,53 según el esquema de la C-3 frente a los **85 km** declarados
  como longitud de la línea en `lineas.json`; discrepancia por confirmar. Los kms de
  S-003 (hasta Buñol, 45,73) y S-004 (Utiel–Buñol, 43) dependen de esos PK.
- **C3 — Venta Mina:** PK 59,83; no tiene hora en S-004 y no figura como parada con hora.
- **C5 — Puçol:** 22,11 km según el esquema de la C-5 frente a 22,5 km de la línea
  Valencia-Tarragona. En S-005 se usa 22,11 como origen (kms relativos, no afecta a las
  diferencias salvo por decimales).
- **C6 — dos kilometrajes de la línea 600:**
  - PK clásicos (usados en S-006): Nord 0, Font de Sant Lluís 3,8, Cabanyal 5,4,
    Roca-Cúper 11,9, Albuixech 13,7, Massalfassar 15,2, El Puig 18,8, Puçol 22,5,
    Sagunt 29,2, Les Valls 34,8, Almenara 38,9, La Llosa 41, Xilxes 43, Moncofa 47,9,
    Nules-La Vilavella 51,6, Borriana-Les Alqueries 58, Vila-real 62,2, Almassora 65,1,
    Castelló de la Plana 69,2.
  - «Nuevo km» (Corredor Mediterráneo; esquema de la C-6 en Wikipedia), unos 4 km mayor:
    Masalfassar 19,293, Puzol 26,642, Sagunto 33,383, Villarreal 66,343, Castellón
    73,544. **No se usa** en este informe ni en `horarios.json`.
  - La longitud de la línea figura como 77 km (València–Castelló) en `lineas.json`,
    frente a 69,2 km de los PK clásicos y ~73,5 km del «nuevo km»: discrepancia por
    confirmar.
- **C1/C2/C3/C5 — longitudes de línea:** las longitudes de `lineas.json` (63, 84, 85 y
  90 km) no coinciden con el último PK de cada esquema; son datos de otra fuente y
  quedan pendientes de contraste.

### C4 — sin horarios
Línea fuera de servicio desde el 03-04-2020 (estación Xirivella-l'Alter cerrada). No se
incluye ningún servicio para C4. Se prevé una nueva estación en Xirivella que sustituya
a la C4 (no confirmado).

## 5. Situación de obras, DANA y avisos del operador (consultado 2026-12-31)

- **C1:** reabierta tras la DANA el 13-11-2024 (Silla–Gandia) y el 16-12-2024
  (València–Catarroja).
- **C2:** tramo L'Alcúdia de Crespins–Moixent (Montesa, Vallada, Moixent) cubierto con
  autobús por obras de duplicación. Los trenes llegan hasta L'Alcúdia de Crespins /
  Xàtiva.
- **C3:** cortada por la DANA desde el 30-10-2024; reabierta hasta Buñol; el tramo
  Buñol–Utiel se cubre con autobús (plan alternativo). Desde el 30-11-2026 la cabecera
  ferroviaria es **València-La Font de Sant Lluís** (no València Nord), con autobús
  lanzadera Sant Isidre–Font de Sant Lluís. Hay 1 tren diario València Nord–Buñol
  (06:25) y 1 Buñol–València Nord (22:33).
- **C4:** fuera de servicio desde el 03-04-2020; sin horarios.
- **C5:** tramo Sagunto–Caudiel (y servicio Puçol–Caudiel) suspendido desde el
  17-02-2025 por obras; plan alternativo por autobús. Entre semana la C5 no llega a
  València: enlace en Puçol o Sagunt con la C6.
- **C6:** servicio activo; 12 trenes diarios prolongan a Vinaròs.
- **Avisos de Renfe (no verificados en fuente oficial):** «nuevos horarios a partir del
  21-12-2026» en C1, C2, C3 y C6, y servicio reducido en Navidad (24, 25, 31 de
  diciembre y 1 de enero).

## 6. Límites y próximos pasos

- **Datos públicos no oficiales, estado `por_confirmar`.** No es documento oficial del
  operador (Renfe) ni del administrador de infraestructura (Adif). No válido para
  planificar viajes reales ni para operación ferroviaria.
- Horarios en estado `borrador`, versión `borrador-2026-12-31-publico`, periodo «Muestra
  de un servicio por línea (laborable salvo indicación); consultado 2026-12-31». No se
  publica ningún horario como `vigente` (requiere G2, fuente oficial, versión y periodo
  de validez).
- Huecos declarados: velocidades máximas en C1–C5 y electrificación C4 (`sin dato`);
  minutos de Xirivella-Alqueries, Circuit Ricardo Tormo y Cheste en S-003 (`sin dato`;
  el `kms` sí consta por PK); hora de Venta Mina en S-004; tramos València Nord–Puçol en
  C5; PK propio de Platja i Grau de Gandia (`sin dato`).
- Itinerarios en `horarios.json`: cada parada tiene `estacion`, `minutos` y `kms`
  (sin campo `hora`) y cada servicio lleva `origen`. Los kms son diferencias de PK según
  esquemas de Wikipedia (no oficial) y dependen de las discrepancias de 4.4.
- Próximos pasos: obtener documento oficial de líneas y estaciones y libro de horarios
  de Renfe/Adif con versión y fecha; resolver discrepancias de longitud, número de
  estaciones y kilometraje (Silla 12,2/12,12; Xàtiva 55,62/55,52; Utiel 92,53 frente a
  85 km; Puçol 22,11/22,5; línea 600 clásica frente a «nuevo km» y 77 km); confirmar
  avisos de nuevos horarios 21-12-2026 y servicio de Navidad; actualizar las
  referencias de `data/circulacion/registro.json` (fuera de este ámbito).

## 7. Fuentes y fecha de consulta

Todas consultadas el **2026-12-31** (fuentes públicas no oficiales; URL base):

| Fuente | URL base | Uso |
| --- | --- | --- |
| Wikipedia (Cercanías Valencia y artículos de cada línea) | https://es.wikipedia.org/wiki/Cercan%C3%ADas_Valencia | Líneas, estaciones, longitudes, ancho, electrificación, velocidad máxima C6 |
| Wikipedia (esquemas de las líneas C-1, C-2, C-3, C-5 y C-6, artículos de estación y artículo de la línea Valencia-Tarragona / línea 600) | https://es.wikipedia.org | Puntos kilométricos (PK) de estaciones para los `kms` acumulados (no oficial) |
| horariosvlc.es | https://horariosvlc.es | Horarios de muestra C5 |
| mapadetrenes.com | https://www.mapadetrenes.com | Horarios de muestra C1, C2, C6 |
| trentribe.com | https://www.trentribe.com | Horarios de muestra C3 (tren y autobús) y C5 |
| trenfiable.es | https://www.trenfiable.es | Horarios de muestra C1, C2, C6 |
| radardetrenes.com | https://www.radardetrenes.com | Contraste horarios |
| cercanias.info | https://cercanias.info | Líneas y estaciones |
| conocevalencia.es | https://www.conocevalencia.es | Líneas y estaciones |

> Las URL base corresponden a los dominios citados en la consulta; no se han archivado
> enlaces profundos ni capturas. No se ha accedido a documento oficial del operador ni
> del administrador de infraestructura.

## Bloque de auditoría

- **Acción (1):** escritura en `data/lineas/lineas.json` y `data/lineas/horarios.json`
  (sustitución de líneas ficticias L-01..L-03 y servicios S-001..S-005 por C1–C6 y
  servicios de muestra S-001..S-006) y creación del informe.
- **Acción (2, 2026-12-31):** corrección de `data/lineas/horarios.json`: en cada parada
  se sustituye `hora` por `minutos` (desde la primera parada del servicio) y `kms`
  (PK de la estación menos PK de la primera parada); se añade `origen` a cada servicio;
  se amplía `source` con los PK de Wikipedia y se añade el campo raíz `criterio` y los
  avisos de PK en las `notas` de cada servicio. Informe ampliado con la sección 4
  «Itinerarios: minutos y kilómetros acumulados» (criterio, PK por línea, tablas
  estación–minutos–kms y discrepancias de kilometraje). `data/lineas/lineas.json` no se
  ha tocado en esta segunda acción.
- **Archivos:**
  - `data/lineas/lineas.json` (acción 1)
  - `data/lineas/horarios.json`
  - `reports/lineas/2026-12-31-lineas-cercanias-valencia.md`
- **Fuente:** Wikipedia (artículos de línea, de estación, de la línea
  Valencia-Tarragona/línea 600 y esquemas de C-1, C-2, C-3, C-5 y C-6; PK de estaciones),
  horariosvlc.es, mapadetrenes.com, trentribe.com, trenfiable.es, radardetrenes.com,
  cercanias.info, conocevalencia.es — consulta 2026-12-31; fuentes públicas **no
  oficiales** (GTFS/GTFS-RT reproducidos por agregadores y esquemas de Wikipedia).
- **Confirmación:** G1 — autorización explícita del usuario el 2026-12-31 (datos y
  fuente; corrección de horarios.json a minutos/kms el 2026-12-31). Estado
  `por_confirmar` / `borrador`; sin publicación como `vigente` (no G2).
- **Resultado:** datos actualizados y validados con `scripts/validar-proyecto.ps1`.
  Discrepancias de kilometraje marcadas «por confirmar» (sección 4.4); sin dato de hora
  en tres paradas de S-003.
