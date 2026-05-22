#!/usr/bin/env pwsh
# pull-memory.ps1 — Baja memorias del repo central y las copia a cada proyecto local
# Compatible con PowerShell 5.1
# Busca proyectos en rutas comunes: C:\wamp64\www, C:\Proyectos, C:\Proyectos\antigravity, etc.

$ErrorActionPreference = 'Stop'
$repoRoot = $PSScriptRoot | Split-Path -Parent
$claudeProjects = $env:USERPROFILE + '\.claude\projects'

# Rutas comunes donde pueden estar los proyectos
$commonPaths = @(
    'C:\wamp64\www',
    'C:\Proyectos',
    'C:\Proyectos\antigravity',
    'C:\Users\' + $env:USERNAME + '\Proyectos',
    'C:\Users\' + $env:USERNAME + '\Desktop',
    'C:\xampp\htdocs'
)

Write-Host '=== Claude Memory Sync — PULL ===' -ForegroundColor Cyan

# 1. Pull desde GitHub
Set-Location $repoRoot
$pullOutput = cmd /c 'git pull origin main 2>&1'
if ($LASTEXITCODE -ne 0) {
    Write-Warning ('Pull failed. Output: ' + $pullOutput)
    Write-Host 'Revisa la conexion a GitHub.'
    exit 1
}

# 2. Copiar memorias del repo a cada proyecto local
$centralProjects = Join-Path $repoRoot 'projects'
if (-not (Test-Path $centralProjects)) {
    Write-Warning 'No hay carpeta projects en el repo central.'
    exit 1
}

$synced = 0
foreach ($projDir in Get-ChildItem -Path $centralProjects -Directory) {
    $srcMemory = $projDir.FullName
    $projName = $projDir.Name
    $found = $false

    # Buscar en .claude/projects primero
    $possibleLocals = Get-ChildItem -Path $claudeProjects -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -like ('*' + $projName + '*') }

    # Si no está en .claude/projects, buscar en rutas comunes
    if (-not $possibleLocals) {
        $allCandidates = @()
        foreach ($basePath in $commonPaths) {
            if (Test-Path $basePath) {
                $candidates = Get-ChildItem -Path $basePath -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -like ('*' + $projName + '*') }
                if ($candidates) { $allCandidates += $candidates }
            }
        }
        if ($allCandidates) { $possibleLocals = $allCandidates }
    }

    # Si no se encontró en ningún lado, crear la carpeta de memoria en .claude/projects
    if (-not $possibleLocals) {
        $fallbackDir = Join-Path $claudeProjects ('C--' + $projName.Replace('-', '_').Replace('\', '_'))
        Write-Host ('Creando memoria en: ' + $fallbackDir) -ForegroundColor Yellow
        if (-not (Test-Path $fallbackDir)) {
            New-Item -ItemType Directory -Path $fallbackDir -Force | Out-Null
        }
        $possibleLocals = @(Get-Item $fallbackDir)
    }

    foreach ($localDir in $possibleLocals) {
        $destMemory = Join-Path $localDir.FullName 'memory'
        if (-not (Test-Path $destMemory)) {
            New-Item -ItemType Directory -Path $destMemory -Force | Out-Null
        }

        $localName = $localDir.Name
        Write-Host ('Updating: ' + $localName) -ForegroundColor Green
        Get-ChildItem -Path $srcMemory -Recurse | ForEach-Object {
            $relPath = $_.FullName.Substring($srcMemory.Length + 1)
            $destPath = Join-Path $destMemory $relPath
            if ($_.PSIsContainer) {
                if (-not (Test-Path $destPath)) { New-Item -ItemType Directory -Path $destPath -Force | Out-Null }
            } else {
                Copy-Item -Path $_.FullName -Destination $destPath -Force
            }
        }
        $synced++
    }
}

Write-Host ('Done! Updated ' + $synced + ' project(s) from remote.') -ForegroundColor Cyan
Write-Host 'Your Claude memories are now in sync with this PC.' -ForegroundColor Yellow
