<#
.SYNOPSIS
    Inicializa o replica el Sprint Issue Development System en cualquier proyecto de software.
.DESCRIPTION
    Inyecta la habilidad oficial de Antigravity (.agents/skills/sprint-issue-developer) y
    la plantilla estandarizada de prompts (docs/prompts/sprint_issue_development_guide.md)
    en el directorio objetivo del proyecto.
.PARAMETER RutaProyecto
    Ruta del proyecto de software donde se instalará el sistema. Por defecto: "." (directorio actual).
.EXAMPLE
    .\init-sprint-system.ps1 -RutaProyecto "C:\xampp\htdocs\MiProyecto"
#>

[CmdletBinding()]
param (
    [Parameter(Position = 0, Mandatory = $false)]
    [string]$RutaProyecto = "."
)

# Resolver ruta absoluta
$targetPath = (Resolve-Path $RutaProyecto -ErrorAction SilentlyContinue)
if (-not $targetPath) {
    if (-not (Test-Path $RutaProyecto)) {
        New-Item -ItemType Directory -Path $RutaProyecto -Force | Out-Null
    }
    $targetPath = (Resolve-Path $RutaProyecto).Path
} else {
    $targetPath = $targetPath.Path
}

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host " Inicializador: Sprint Issue Development System" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "Directorio objetivo: $targetPath" -ForegroundColor Yellow

# Directorio maestro de origen
$masterSource = "C:\xampp\htdocs\Sprint Issue Development System"

# Validar que exista el repositorio maestro
if (-not (Test-Path $masterSource)) {
    Write-Host "[-] Error: No se encontro el directorio maestro en: $masterSource" -ForegroundColor Red
    exit 1
}

# 1. Rutas de destino
$destAgentsSkill = Join-Path -Path $targetPath -ChildPath ".agents\skills\sprint-issue-developer"
$destDocsPrompts = Join-Path -Path $targetPath -ChildPath "docs\prompts"

# 2. Crear carpetas de destino
Write-Host "[+] Creando estructura de carpetas..." -ForegroundColor Green
New-Item -ItemType Directory -Path $destAgentsSkill -Force | Out-Null
New-Item -ItemType Directory -Path $destDocsPrompts -Force | Out-Null

# 3. Copiar SKILL.md
$srcSkill = Join-Path -Path $masterSource -ChildPath ".agents\skills\sprint-issue-developer\SKILL.md"
$dstSkill = Join-Path -Path $destAgentsSkill -ChildPath "SKILL.md"
if (Test-Path $srcSkill) {
    Copy-Item -Path $srcSkill -Destination $dstSkill -Force
    Write-Host "[OK] Habilidad inyectada: .agents\skills\sprint-issue-developer\SKILL.md" -ForegroundColor Green
} else {
    Write-Host "[!] Advertencia: No se encontro SKILL.md en $srcSkill" -ForegroundColor Yellow
}

# 4. Copiar Guia de Prompts
$srcGuide = Join-Path -Path $masterSource -ChildPath "docs\prompts\sprint_issue_development_guide.md"
$dstGuide = Join-Path -Path $destDocsPrompts -ChildPath "sprint_issue_development_guide.md"
if (Test-Path $srcGuide) {
    Copy-Item -Path $srcGuide -Destination $dstGuide -Force
    Write-Host "[OK] Guia inyectada: docs\prompts\sprint_issue_development_guide.md" -ForegroundColor Green
} else {
    Write-Host "[!] Advertencia: No se encontro la guia en $srcGuide" -ForegroundColor Yellow
}

# 5. Opcional: Copiar plantillas de GitHub (.github) si no existen
$srcGithub = Join-Path -Path $masterSource -ChildPath ".github"
$dstGithub = Join-Path -Path $targetPath -ChildPath ".github"
if ((Test-Path $srcGithub) -and (-not (Test-Path $dstGithub))) {
    Copy-Item -Path $srcGithub -Destination $dstGithub -Recurse -Force
    Write-Host "[OK] Plantillas de GitHub inyectadas (.github/)" -ForegroundColor Green
}

# 6. Comprobar / Inicializar Git
$gitFolder = Join-Path -Path $targetPath -ChildPath ".git"
if (-not (Test-Path $gitFolder)) {
    Write-Host "[*] Inicializando repositorio Git local..." -ForegroundColor Yellow
    Push-Location $targetPath
    git init | Out-Null
    Pop-Location
    Write-Host "[OK] Git inicializado en $targetPath" -ForegroundColor Green
}

Write-Host ""
Write-Host "[EXITO] Sprint Issue Development System inyectado con exito!" -ForegroundColor Green
Write-Host "----------------------------------------------------------" -ForegroundColor Gray
Write-Host "Flujo de trabajo para este proyecto:" -ForegroundColor White
Write-Host " 1. Abre el proyecto en Antigravity." -ForegroundColor Gray
Write-Host " 2. Consulta 'docs/prompts/sprint_issue_development_guide.md' para estructurar el prompt." -ForegroundColor Gray
Write-Host " 3. Activa la habilidad con '@sprint-issue-developer' para iniciar el desarrollo del Issue." -ForegroundColor Gray
Write-Host "==========================================================" -ForegroundColor Cyan
