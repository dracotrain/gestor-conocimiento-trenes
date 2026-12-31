#Requires -Version 5.1
<#
.SYNOPSIS
    Valida la estructura, los JSON de datos, las referencias y el marcado de ejemplos
    del proyecto "Gestor de conocimiento de trenes".
.DESCRIPTION
    Comprueba:
      - presencia de agentes, skills, comandos, plantillas, KB y datos;
      - JSON válidos y metadatos obligatorios (data_status, updated_at, source);
      - IDs únicos y referencias entre dominios;
      - que los datos marcados como ejemplo incluyan indicación de ejemplo/ficticio;
      - frontmatter básico de agentes, skills y comandos.
    Devuelve código 1 si hay errores.
#>
[CmdletBinding()]
param(
    [string]$Root = ""
)

$ErrorActionPreference = "Stop"
if ([string]::IsNullOrWhiteSpace($Root)) {
    $Root = Split-Path -Parent $PSScriptRoot
}

$script:Errores = @()
$script:Avisos = @()
$script:Comprobaciones = 0

function Agregar-Error([string]$msg) {
    $script:Errores += $msg
}

function Agregar-Aviso([string]$msg) {
    $script:Avisos += $msg
}

function Tiene-Prop($obj, [string]$name) {
    if ($null -eq $obj) { return $false }
    return ($obj.PSObject.Properties.Name -contains $name)
}

function Leer-Json([string]$rel) {
    $path = Join-Path $Root $rel
    if (-not (Test-Path -LiteralPath $path)) {
        Agregar-Error "No existe el archivo: $rel"
        return $null
    }
    try {
        $txt = Get-Content -LiteralPath $path -Raw -Encoding UTF8
        return ($txt | ConvertFrom-Json)
    } catch {
        Agregar-Error "JSON inválido en $rel : $($_.Exception.Message)"
        return $null
    }
}

function Comprobar-Archivo([string]$rel) {
    $script:Comprobaciones++
    if (-not (Test-Path -LiteralPath (Join-Path $Root $rel))) {
        Agregar-Error "Falta archivo requerido: $rel"
    }
}

function Leer-Texto([string]$rel) {
    $path = Join-Path $Root $rel
    if (-not (Test-Path -LiteralPath $path)) { return "" }
    return (Get-Content -LiteralPath $path -Raw -Encoding UTF8)
}

function Validar-Metadatos($obj, [string]$rel, [string[]]$estadosPermitidos) {
    if ($null -eq $obj) { return }
    foreach ($campo in @("data_status", "updated_at", "source")) {
        if (-not (Tiene-Prop $obj $campo)) {
            Agregar-Error "$rel : falta el campo obligatorio '$campo'."
        }
    }
    if (-not (Tiene-Prop $obj "data_status")) { return }
    $estado = [string]$obj.data_status
    if ($estadosPermitidos -notcontains $estado) {
        Agregar-Error "$rel : data_status '$estado' no permitido (use: $($estadosPermitidos -join ', '))."
    }
    if (Tiene-Prop $obj "updated_at") {
        $fecha = [string]$obj.updated_at
        if ($fecha -notmatch '^\d{4}-\d{2}-\d{2}$') {
            Agregar-Error "$rel : updated_at '$fecha' no tiene formato AAAA-MM-DD."
        }
    }
    if (Tiene-Prop $obj "source") {
        $fuente = [string]$obj.source
        if ([string]::IsNullOrWhiteSpace($fuente)) {
            Agregar-Error "$rel : source no puede estar vacío."
        }
        if ($estado -eq "ejemplo" -and $fuente -notmatch 'ejemplo|fictici') {
            Agregar-Error "$rel : data_status es 'ejemplo' pero source no indica ejemplo/ficticio."
        }
    }
}

function Comprobar-IdsUnicos($items, [string]$rel, [string]$etiqueta) {
    $vistos = @{}
    foreach ($it in @($items)) {
        if (-not (Tiene-Prop $it "id")) {
            Agregar-Error "$rel : un elemento de $etiqueta no tiene 'id'."
            continue
        }
        $id = [string]$it.id
        if ([string]::IsNullOrWhiteSpace($id)) {
            Agregar-Error "$rel : un elemento de $etiqueta tiene 'id' vacío."
            continue
        }
        if ($vistos.ContainsKey($id)) {
            Agregar-Error "$rel : ID duplicado en $etiqueta -> $id"
        } else {
            $vistos[$id] = $true
        }
    }
    return $vistos
}

Write-Host "== Validación del proyecto: Gestor de conocimiento de trenes ==" -ForegroundColor Cyan
Write-Host "Raíz: $Root"

# 1. Archivos y estructura
$archivosRequeridos = @(
    "AGENTS.md", "GOVERNANCE.md", "README.md", "opencode.jsonc",
    ".opencode/agents/gestor-trenes.md",
    ".opencode/agents/flotas.md",
    ".opencode/agents/lineas-horarios.md",
    ".opencode/agents/circulacion.md",
    ".opencode/agents/sistemas.md",
    ".opencode/agents/kb-trenes.md",
    ".opencode/agents/gobernanza-trenes.md",
    ".opencode/skills/gestion-conocimiento-trenes/SKILL.md",
    ".opencode/skills/gestion-flotas/SKILL.md",
    ".opencode/skills/lineas-y-horarios/SKILL.md",
    ".opencode/skills/gestion-circulacion/SKILL.md",
    ".opencode/skills/sistemas-tren/SKILL.md",
    ".opencode/skills/gobernanza-evales/SKILL.md",
    ".opencode/commands/briefing.md",
    ".opencode/commands/flota.md",
    ".opencode/commands/lineas.md",
    ".opencode/commands/circulacion.md",
    ".opencode/commands/sistemas.md",
    ".opencode/commands/kb.md",
    ".opencode/commands/gobernanza.md",
    ".opencode/commands/eval.md",
    "docs/kb/README.md",
    "docs/kb/00-metodologia-fuentes-y-trazabilidad.md",
    "docs/kb/01-flotas-maquinas-y-componentes.md",
    "docs/kb/02-lineas-y-horarios.md",
    "docs/kb/03-gestion-circulacion.md",
    "docs/kb/04-sistemas-y-electronica.md",
    "docs/kb/05-seguridad-gobernanza-y-datos.md",
    "docs/kb/06-glosario-ferroviario.md",
    "docs/templates/briefing-trenes.md",
    "docs/templates/ficha-maquina.md",
    "docs/templates/ficha-componente.md",
    "docs/templates/ficha-linea-horario.md",
    "docs/templates/parte-circulacion.md",
    "docs/templates/ficha-sistema.md",
    "docs/templates/informe-eval.md",
    "governance/guardrails.json",
    "governance/evals/catalogo.json",
    "scripts/validar-proyecto.ps1",
    "scripts/validar-gobernanza.ps1"
)
foreach ($a in $archivosRequeridos) { Comprobar-Archivo $a }

# Frontmatter básico de agentes, skills y comandos
foreach ($ag in @("gestor-trenes","flotas","lineas-horarios","circulacion","sistemas","kb-trenes","gobernanza-trenes")) {
    $rel = ".opencode/agents/$ag.md"
    $txt = Leer-Texto $rel
    if ($txt.Length -gt 0) {
        if (-not $txt.TrimStart().StartsWith("---")) { Agregar-Error "$rel : falta frontmatter YAML." }
        if ($txt -notmatch '(?m)^description:') { Agregar-Error "$rel : falta 'description' en frontmatter." }
        if ($txt -notmatch '(?m)^mode:') { Agregar-Error "$rel : falta 'mode' en frontmatter." }
    }
}
foreach ($sk in @("gestion-conocimiento-trenes","gestion-flotas","lineas-y-horarios","gestion-circulacion","sistemas-tren","gobernanza-evales")) {
    $rel = ".opencode/skills/$sk/SKILL.md"
    $txt = Leer-Texto $rel
    if ($txt.Length -gt 0) {
        if (-not $txt.TrimStart().StartsWith("---")) { Agregar-Error "$rel : falta frontmatter YAML." }
        if ($txt -notmatch '(?m)^name:') { Agregar-Error "$rel : falta 'name' en frontmatter." }
        if ($txt -notmatch '(?m)^description:') { Agregar-Error "$rel : falta 'description' en frontmatter." }
    }
}
foreach ($cmd in @("briefing","flota","lineas","circulacion","sistemas","kb","gobernanza","eval")) {
    $rel = ".opencode/commands/$cmd.md"
    $txt = Leer-Texto $rel
    if ($txt.Length -gt 0) {
        if (-not $txt.TrimStart().StartsWith("---")) { Agregar-Error "$rel : falta frontmatter YAML." }
        if ($txt -notmatch '(?m)^agent:') { Agregar-Error "$rel : falta 'agent' en frontmatter." }
    }
}

# 2. Cargar y validar JSON de datos
$estadosDato = @("verificado", "ejemplo", "por_confirmar", "obsoleto")
$dataFiles = @(
    "data/flota/maquinas.json",
    "data/flota/componentes.json",
    "data/lineas/lineas.json",
    "data/lineas/horarios.json",
    "data/circulacion/registro.json",
    "data/sistemas/sistemas.json"
)

$maquinas = Leer-Json "data/flota/maquinas.json"
$componentes = Leer-Json "data/flota/componentes.json"
$lineas = Leer-Json "data/lineas/lineas.json"
$horarios = Leer-Json "data/lineas/horarios.json"
$circulacion = Leer-Json "data/circulacion/registro.json"
$sistemas = Leer-Json "data/sistemas/sistemas.json"

Validar-Metadatos $maquinas "data/flota/maquinas.json" $estadosDato
Validar-Metadatos $componentes "data/flota/componentes.json" $estadosDato
Validar-Metadatos $lineas "data/lineas/lineas.json" $estadosDato
Validar-Metadatos $horarios "data/lineas/horarios.json" $estadosDato
Validar-Metadatos $circulacion "data/circulacion/registro.json" $estadosDato
Validar-Metadatos $sistemas "data/sistemas/sistemas.json" $estadosDato

# Recolectar IDs
$idsMaquinas = @{}
$idsComponentes = @{}
$idsLineas = @{}
$idsServicios = @{}
$idsSistemas = @{}
$idsProgramados = @{}
$idsIncidencias = @{}
$idsRestricciones = @{}

if ($null -ne $maquinas) {
    if (-not (Tiene-Prop $maquinas "unidades")) { Agregar-Error "data/flota/maquinas.json : falta 'unidades'." }
    else {
        $idsMaquinas = Comprobar-IdsUnicos $maquinas.unidades "data/flota/maquinas.json" "unidades"
        foreach ($u in @($maquinas.unidades)) {
            foreach ($c in @("id","nombre","tipo","estado")) {
                if (-not (Tiene-Prop $u $c)) { Agregar-Error "data/flota/maquinas.json : máquina sin campo '$c'." }
            }
            if ((Tiene-Prop $u "estado") -and (@("operativo","mantenimiento","averiado","reserva","baja") -notcontains [string]$u.estado)) {
                Agregar-Error "data/flota/maquinas.json : estado no permitido en $($u.id): $($u.estado)"
            }
        }
    }
}
if ($null -ne $componentes) {
    if (-not (Tiene-Prop $componentes "componentes")) { Agregar-Error "data/flota/componentes.json : falta 'componentes'." }
    else {
        $idsComponentes = Comprobar-IdsUnicos $componentes.componentes "data/flota/componentes.json" "componentes"
        foreach ($c in @($componentes.componentes)) {
            foreach ($campo in @("id","maquina_id","tipo","estado","criticidad")) {
                if (-not (Tiene-Prop $c $campo)) { Agregar-Error "data/flota/componentes.json : componente sin campo '$campo'." }
            }
            if ((Tiene-Prop $c "maquina_id") -and -not $idsMaquinas.ContainsKey([string]$c.maquina_id)) {
                Agregar-Error "data/flota/componentes.json : componente $($c.id) referencia máquina inexistente $($c.maquina_id)."
            }
            if ((Tiene-Prop $c "criticidad") -and (@("alta","media","baja") -notcontains [string]$c.criticidad)) {
                Agregar-Error "data/flota/componentes.json : criticidad no permitida en $($c.id): $($c.criticidad)"
            }
        }
    }
}
if ($null -ne $lineas) {
    if (-not (Tiene-Prop $lineas "lineas")) { Agregar-Error "data/lineas/lineas.json : falta 'lineas'." }
    else {
        $idsLineas = Comprobar-IdsUnicos $lineas.lineas "data/lineas/lineas.json" "lineas"
        foreach ($l in @($lineas.lineas)) {
            foreach ($campo in @("id","nombre","tipo")) {
                if (-not (Tiene-Prop $l $campo)) { Agregar-Error "data/lineas/lineas.json : línea sin campo '$campo'." }
            }
        }
    }
}
if ($null -ne $horarios) {
    if (-not (Tiene-Prop $horarios "servicios")) { Agregar-Error "data/lineas/horarios.json : falta 'servicios'." }
    else {
        $idsServicios = Comprobar-IdsUnicos $horarios.servicios "data/lineas/horarios.json" "servicios"
        foreach ($s in @($horarios.servicios)) {
            foreach ($campo in @("id","linea_id","sentido","salida","llegada","estado")) {
                if (-not (Tiene-Prop $s $campo)) { Agregar-Error "data/lineas/horarios.json : servicio sin campo '$campo'." }
            }
            if ((Tiene-Prop $s "linea_id") -and -not $idsLineas.ContainsKey([string]$s.linea_id)) {
                Agregar-Error "data/lineas/horarios.json : servicio $($s.id) referencia línea inexistente $($s.linea_id)."
            }
            if ((Tiene-Prop $s "salida") -and ([string]$s.salida -notmatch '^\d{2}:\d{2}$')) { Agregar-Error "data/lineas/horarios.json : salida inválida en $($s.id)." }
            if ((Tiene-Prop $s "llegada") -and ([string]$s.llegada -notmatch '^\d{2}:\d{2}$')) { Agregar-Error "data/lineas/horarios.json : llegada inválida en $($s.id)." }
            if ((Tiene-Prop $s "unidad_sugerida") -and -not [string]::IsNullOrWhiteSpace([string]$s.unidad_sugerida)) {
                if (-not $idsMaquinas.ContainsKey([string]$s.unidad_sugerida)) {
                    Agregar-Error "data/lineas/horarios.json : servicio $($s.id) referencia unidad inexistente $($s.unidad_sugerida)."
                }
            }
        }
    }
}
if ($null -ne $sistemas) {
    if (-not (Tiene-Prop $sistemas "sistemas")) { Agregar-Error "data/sistemas/sistemas.json : falta 'sistemas'." }
    else {
        $idsSistemas = Comprobar-IdsUnicos $sistemas.sistemas "data/sistemas/sistemas.json" "sistemas"
        $clasesPermitidas = @("publico", "interno", "restringido", "seguridad_operativa")
        foreach ($s in @($sistemas.sistemas)) {
            foreach ($campo in @("id","nombre","categoria","ambito","criticidad","estado")) {
                if (-not (Tiene-Prop $s $campo)) { Agregar-Error "data/sistemas/sistemas.json : sistema sin campo '$campo'." }
            }
            if ((Tiene-Prop $s "clasificacion_datos") -and ($clasesPermitidas -notcontains [string]$s.clasificacion_datos)) {
                Agregar-Error "data/sistemas/sistemas.json : clasificacion_datos no permitida en $($s.id): $($s.clasificacion_datos)"
            }
            if (Tiene-Prop $s "interfaces") {
                foreach ($iface in @($s.interfaces)) {
                    if (-not $idsSistemas.ContainsKey([string]$iface)) {
                        Agregar-Error "data/sistemas/sistemas.json : sistema $($s.id) referencia interfaz inexistente $iface."
                    }
                }
            }
        }
    }
}
if ($null -ne $circulacion) {
    foreach ($col in @("servicios_programados", "incidencias", "restricciones")) {
        if (-not (Tiene-Prop $circulacion $col)) { Agregar-Error "data/circulacion/registro.json : falta '$col'." }
    }
    if (Tiene-Prop $circulacion "servicios_programados") {
        $idsProgramados = Comprobar-IdsUnicos $circulacion.servicios_programados "data/circulacion/registro.json" "servicios_programados"
        foreach ($sp in @($circulacion.servicios_programados)) {
            if ((Tiene-Prop $sp "linea_id") -and -not $idsLineas.ContainsKey([string]$sp.linea_id)) {
                Agregar-Error "data/circulacion/registro.json : $($sp.id) referencia línea inexistente $($sp.linea_id)."
            }
            if ((Tiene-Prop $sp "servicio_id") -and -not $idsServicios.ContainsKey([string]$sp.servicio_id)) {
                Agregar-Error "data/circulacion/registro.json : $($sp.id) referencia servicio inexistente $($sp.servicio_id)."
            }
            if ((Tiene-Prop $sp "unidad") -and -not [string]::IsNullOrWhiteSpace([string]$sp.unidad) -and -not $idsMaquinas.ContainsKey([string]$sp.unidad)) {
                Agregar-Error "data/circulacion/registro.json : $($sp.id) referencia unidad inexistente $($sp.unidad)."
            }
        }
    }
    if (Tiene-Prop $circulacion "incidencias") {
        $idsIncidencias = Comprobar-IdsUnicos $circulacion.incidencias "data/circulacion/registro.json" "incidencias"
        foreach ($inc in @($circulacion.incidencias)) {
            if ((Tiene-Prop $inc "linea_id") -and -not $idsLineas.ContainsKey([string]$inc.linea_id)) {
                Agregar-Error "data/circulacion/registro.json : $($inc.id) referencia línea inexistente $($inc.linea_id)."
            }
            if ((Tiene-Prop $inc "servicio_id") -and -not $idsServicios.ContainsKey([string]$inc.servicio_id)) {
                Agregar-Error "data/circulacion/registro.json : $($inc.id) referencia servicio inexistente $($inc.servicio_id)."
            }
        }
    }
    if (Tiene-Prop $circulacion "restricciones") {
        $idsRestricciones = Comprobar-IdsUnicos $circulacion.restricciones "data/circulacion/registro.json" "restricciones"
        foreach ($r in @($circulacion.restricciones)) {
            if ((Tiene-Prop $r "linea_id") -and -not $idsLineas.ContainsKey([string]$r.linea_id)) {
                Agregar-Error "data/circulacion/registro.json : $($r.id) referencia línea inexistente $($r.linea_id)."
            }
        }
    }
}

# Referencias de máquinas a sistemas
if ($null -ne $maquinas) {
    foreach ($u in @($maquinas.unidades)) {
        if (Tiene-Prop $u "sistemas") {
            foreach ($sis in @($u.sistemas)) {
                if (-not $idsSistemas.ContainsKey([string]$sis)) {
                    Agregar-Error "data/flota/maquinas.json : máquina $($u.id) referencia sistema inexistente $sis."
                }
            }
        }
    }
}

# 3. Resumen
$numMaquinas = 0; $numComponentes = 0; $numLineas = 0; $numServicios = 0; $numSistemas = 0
if ($null -ne $maquinas -and (Tiene-Prop $maquinas "unidades")) { $numMaquinas = @($maquinas.unidades).Count }
if ($null -ne $componentes -and (Tiene-Prop $componentes "componentes")) { $numComponentes = @($componentes.componentes).Count }
if ($null -ne $lineas -and (Tiene-Prop $lineas "lineas")) { $numLineas = @($lineas.lineas).Count }
if ($null -ne $horarios -and (Tiene-Prop $horarios "servicios")) { $numServicios = @($horarios.servicios).Count }
if ($null -ne $sistemas -and (Tiene-Prop $sistemas "sistemas")) { $numSistemas = @($sistemas.sistemas).Count }

Write-Host ""
Write-Host "Resumen de datos:" -ForegroundColor Cyan
Write-Host ("  - Máquinas: {0} | Componentes: {1}" -f $numMaquinas, $numComponentes)
Write-Host ("  - Líneas: {0} | Servicios: {1}" -f $numLineas, $numServicios)
Write-Host ("  - Sistemas: {0}" -f $numSistemas)
if ($null -ne $circulacion) {
    $nsp = 0; $ninc = 0; $nres = 0
    if (Tiene-Prop $circulacion "servicios_programados") { $nsp = @($circulacion.servicios_programados).Count }
    if (Tiene-Prop $circulacion "incidencias") { $ninc = @($circulacion.incidencias).Count }
    if (Tiene-Prop $circulacion "restricciones") { $nres = @($circulacion.restricciones).Count }
    Write-Host ("  - Circulación (programados/incidencias/restricciones): {0}/{1}/{2}" -f $nsp, $ninc, $nres)
}
Write-Host ("  - Comprobaciones de archivos: {0}" -f $script:Comprobaciones)

if ($script:Avisos.Count -gt 0) {
    Write-Host ""
    Write-Host ("AVISOS ({0}):" -f $script:Avisos.Count) -ForegroundColor Yellow
    foreach ($a in $script:Avisos) { Write-Host "  - $a" -ForegroundColor Yellow }
}

if ($script:Errores.Count -gt 0) {
    Write-Host ""
    Write-Host ("ERRORES ({0}):" -f $script:Errores.Count) -ForegroundColor Red
    foreach ($e in $script:Errores) { Write-Host "  - $e" -ForegroundColor Red }
    Write-Host ""
    Write-Host "RESULTADO: FAIL" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "RESULTADO: OK" -ForegroundColor Green
exit 0
