# Install nstack skills into one or more harness skill folders (Windows PowerShell).
#
#   .\install.ps1                      install into every harness found (Claude Code, Codex, Cursor)
#   .\install.ps1 claude codex         install into the named harnesses
#   .\install.ps1 -To <dir>            install into any folder that holds skills
#   .\install.ps1 -Force ...           replace same-named skills that nstack did not install
#
# Folders: claude ~\.claude\skills, codex ~\.agents\skills, cursor ~\.cursor\skills.
# Codex releases before ~\.agents\skills read ~\.codex\skills: use -To for those.
# A skill folder that exists without nstack's marker (for example tstack's
# babysit-pr) is skipped unless -Force is given.
param(
    [Parameter(Position = 0, ValueFromRemainingArguments = $true)][string[]]$Harness = @(),
    [string[]]$To = @(),
    [switch]$Force
)
$ErrorActionPreference = 'Stop'

$src = Join-Path $PSScriptRoot 'skills'
$home_ = if ($env:NSTACK_HOME) { $env:NSTACK_HOME } else { $HOME }
# harness -> folder that holds its skills, and the folders whose presence means it is installed
$map = [ordered]@{
    claude = @{ skills = '.claude\skills'; detect = @('.claude') }
    codex  = @{ skills = '.agents\skills'; detect = @('.codex', '.agents') }
    cursor = @{ skills = '.cursor\skills'; detect = @('.cursor') }
}
$targets = New-Object System.Collections.Generic.List[string]

foreach ($h in $Harness) {
    if (-not $map.Contains($h)) { throw "unknown harness: $h (use claude, codex, cursor, or -To <dir>)" }
    $targets.Add((Join-Path $home_ $map[$h].skills))
}
foreach ($t in $To) { $targets.Add($t) }

if ($targets.Count -eq 0) {
    foreach ($h in $map.Keys) {
        $found = $map[$h].detect | Where-Object { Test-Path (Join-Path $home_ $_) }
        if ($found) { $targets.Add((Join-Path $home_ $map[$h].skills)) }
    }
}
if ($targets.Count -eq 0) {
    Write-Error 'no harness folder found. Name one (claude, codex, cursor) or use -To <dir>.'
    exit 1
}

foreach ($dest in $targets) {
    New-Item -ItemType Directory -Force $dest | Out-Null
    $installed = 0
    $skipped = @()
    foreach ($skill in Get-ChildItem -Directory $src) {
        $out = Join-Path $dest $skill.Name
        if ((Test-Path $out) -and -not (Test-Path (Join-Path $out '.nstack')) -and -not $Force) {
            $skipped += $skill.Name
            continue
        }
        if (Test-Path $out) { Remove-Item -Recurse -Force $out }
        Copy-Item -Recurse $skill.FullName $out
        New-Item -ItemType File (Join-Path $out '.nstack') | Out-Null
        $installed++
    }
    Write-Output "${dest}: installed $installed skills"
    if ($skipped.Count -gt 0) {
        Write-Output "  skipped (not installed by nstack, use -Force to replace): $($skipped -join ' ')"
    }
}

# An earlier nstack install in Codex's old folder would show every skill twice.
$old = Join-Path $home_ '.codex\skills'
if ((Test-Path $old) -and ($targets -notcontains $old) -and
    (Get-ChildItem -Directory $old -ErrorAction SilentlyContinue | Where-Object { Test-Path (Join-Path $_.FullName '.nstack') })) {
    Write-Output "note: $old still holds an older nstack install. Remove those folders if your Codex reads ~\.agents\skills."
}

Write-Output 'next: ask your agent to run /nstack-setup, then use /nstack on a task.'
