#!/usr/bin/env pwsh
# push-memory.ps1 — Sube todas las memorias locales al repo central

$ErrorActionPreference = 'Stop'
$repoRoot = $PSScriptRoot | Split-Path -Parent
$claudeProjects = "$env:USERPROFILE\.claude\projects"

Write-Host "=== Claude Memory Sync — PUSH ===" -ForegroundColor Cyan

# 1. Descubrir proyectos locales con memoria
$projectDirs = Get-ChildItem -Path $claudeProjects -Directory -ErrorAction SilentlyContinue
if (-not $projectDirs) {
    Write-Warning "No se encontraron proyectos en $claudeProjects"
    exit 1
}

$synced = 0
foreach ($projDir in $projectDirs) {
    $srcMemory = Join-Path $projDir.FullName "memory"
    if (-not (Test-Path $srcMemory)) { continue }

    $projName = $projDir.Name -replace '^C--', '' -replace '-', '/'
    # Si el nombre es complejo (como C--wamp64-www-logisticafernaguez), simplificar
    $projName = ($projDir.Name -split '-')[-1]
    if ($projName -eq 'memory') { $projName = ($projDir.Name -split '-')[-2] }

    $destDir = Join-Path $repoRoot "projects\$projName"
    if (-not (Test-Path $destDir)) {
        New-Item -ItemType Directory -Path $destDir -Force | Out-Null
    }

    Write-Host "Syncing: $($projDir.Name) -> projects\$projName" -ForegroundColor Green
    # Robocopy-like copy: mirror directory
    Get-ChildItem -Path $srcMemory -Recurse | ForEach-Object {
        $relPath = $_.FullName.Substring($srcMemory.Length + 1)
        $destPath = Join-Path $destDir $relPath
        if ($_.PSIsContainer) {
            if (-not (Test-Path $destPath)) { New-Item -ItemType Directory -Path $destPath -Force | Out-Null }
        } else {
            Copy-Item -Path $_.FullName -Destination $destPath -Force
        }
    }
    $synced++
}

# 2. Git commit + push
Set-Location $repoRoot

$hasChanges = (git status --short) -ne ""
if ($hasChanges) {
    git add -A
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm"
    git commit -m "memory sync: $timestamp" --quiet
    Write-Host "Committed local changes." -ForegroundColor Green
} else {
    Write-Host "No local memory changes to commit." -ForegroundColor DarkGray
}

# 3. Pull antes de push para evitar conflictos (si trabajaste en otro PC)
Write-Host "Pulling remote changes first..." -ForegroundColor Cyan
$pullOutput = git pull origin main 2>&1
if ($LASTEXITCODE -ne 0 -and $pullOutput -notmatch 'Already up to date') {
    Write-Warning "Pull had issues. Revisa manualmente: $pullOutput"
}

# 4. Push
Write-Host "Pushing to remote..." -ForegroundColor Cyan
$pushOutput = git push origin main 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Warning "Push failed. ¿Creaste el repo en GitHub y conectaste el remote?"
    Write-Host "   git remote add origin https://github.com/grovercs/claude-memories.git"
    exit 1
}

Write-Host "`nDone! Synced $synced project(s)." -ForegroundColor Cyan
Write-Host "Next time in the office, run: .\scripts\pull-memory.ps1" -ForegroundColor Yellow
