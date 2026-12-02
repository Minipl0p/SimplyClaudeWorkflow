# Installe la config Claude de SimplyClaudeWorkflow dans ~/.claude.
# - lie claude/ en ~/.claude/simplyworkflow (formats.md lu par les skills)
# - lie chaque skill de claude/skills/ dans ~/.claude/skills/
# - copie les agents de claude/agents/ dans ~/.claude/agents/
# - met de côté les anciens skills remplacés (next, pause, et tout skill du même nom)
# Relançable sans risque. Liens = jonctions (pas besoin d'être admin).

$ErrorActionPreference = 'Stop'
$repo   = Join-Path $PSScriptRoot 'claude'
$claude = Join-Path $HOME '.claude'
$backup = Join-Path $claude ("backups/simplyworkflow-" + (Get-Date -Format 'yyyyMMdd-HHmmss'))
$retires = @('next', 'pause')

function Save-Old([string]$path) {
    if (-not (Test-Path $path)) { return }
    $item = Get-Item $path -Force
    if ($item.LinkType -eq 'Junction') { $item.Delete(); return }   # ancien lien : on le refait
    New-Item -ItemType Directory -Force $backup | Out-Null
    Move-Item $path (Join-Path $backup $item.Name)
    Write-Host "  sauvegarde : $($item.Name) -> $backup"
}

function New-Link([string]$link, [string]$target) {
    Save-Old $link
    New-Item -ItemType Junction -Path $link -Target $target | Out-Null
    Write-Host "  lien : $link -> $target"
}

New-Item -ItemType Directory -Force (Join-Path $claude 'skills'), (Join-Path $claude 'agents') | Out-Null

Write-Host 'Dossier partagé'
New-Link (Join-Path $claude 'simplyworkflow') $repo

Write-Host 'Skills'
foreach ($name in $retires) { Save-Old (Join-Path $claude "skills/$name") }
foreach ($skill in Get-ChildItem (Join-Path $repo 'skills') -Directory) {
    New-Link (Join-Path $claude "skills/$($skill.Name)") $skill.FullName
}

Write-Host 'Agents'
foreach ($agent in Get-ChildItem (Join-Path $repo 'agents') -Filter *.md) {
    Copy-Item $agent.FullName (Join-Path $claude "agents/$($agent.Name)") -Force
    Write-Host "  copie : $($agent.Name)"
}

Write-Host 'Fait. Relance Claude Code pour charger les skills.'
