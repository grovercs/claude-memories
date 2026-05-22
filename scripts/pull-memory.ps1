#!/usr/bin/env pwsh
# pull-memory.ps1 — Baja memorias del repo central y las copia a cada proyecto local

$ErrorActionPreference = 'Stop'
$repoRoot = $PSScriptRoot | Split-Path -Parent
$claudeProjects = "$env:USERPROFILE\.claude\projects"

Write-Host "=== Claude Memory Sync — PULL ===" -ForegroundColor Cyan

# 1. Pull desde GitHub
Set-Location $repoRoot
$pullOutput = git pull origin main 2>&1
if ($LASTEXITCODE -ne 0 -and $pullOutput -notmatch 'Already up to date|updating') {
    Write-Warning "Pull failed: $pullOutput"
    Write-Host "¿Creaste el repo en GitHub y conectaste el remote?"
    exit 1
}

# 2. Copiar memorias del repo a cada proyecto local
$centralProjects = Join-Path $repoRoot "projects"
if (-not (Test-Path $centralProjects)) {
    Write-Warning "No hay carpeta 'projects' en el repo central."
    exit 1
}

$synced = 0
foreach ($projDir in Get-ChildItem -Path $centralProjects -Directory) {
    $srcMemory = $projDir.FullName
    $projName = "C--" + ($projDir.Name -replace '\\', '-')
    # Intentar encontrar el proyecto local por nombre
    $possibleLocals = Get-ChildItem -Path $claudeProjects -Directory -Filter "*$($projDir.Name)*" -ErrorAction SilentlyContinue

    if (-not $possibleLocals) {
        # Fallback: buscar por el path exacto si conocemos el mapeo
        Write-Warning "No se encontró proyecto local para $($projDir.Name). Salta..."
        continue
    }

    foreach ($localDir in $possibleLocals) {
        $destMemory = Join-Path $localDir.FullName "memory"
        if (-not (Test-Path $destMemory)) {
            New-Item -ItemType Directory -Path $destMemory -Force | Out-Null
        }

        Write-Host "Updating: $($localDir.Name)" -ForegroundColor Green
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
