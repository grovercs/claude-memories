#!/usr/bin/env pwsh
# pull-memory.ps1 — Baja memorias del repo central y las copia a cada proyecto local
# Compatible con PowerShell 5.1

$ErrorActionPreference = 'Stop'
$repoRoot = $PSScriptRoot | Split-Path -Parent
$claudeProjects = $env:USERPROFILE + '\.claude\projects'

Write-Host '=== Claude Memory Sync — PULL ===' -ForegroundColor Cyan

# 1. Pull desde GitHub
Set-Location $repoRoot
$pullOutput = git pull origin main 2>&1
if ($LASTEXITCODE -ne 0) {
    if ($pullOutput -notmatch 'Already up to date' -and $pullOutput -notmatch 'updating') {
        Write-Warning ('Pull failed: ' + $pullOutput)
        Write-Host 'Revisa la conexion a GitHub.'
        exit 1
    }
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

    # Buscar proyecto local por nombre
    $possibleLocals = Get-ChildItem -Path $claudeProjects -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -like ('*' + $projName + '*') }

    if (-not $possibleLocals) {
        Write-Warning ('No se encontro proyecto local para ' + $projName + '. Salta...')
        continue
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
