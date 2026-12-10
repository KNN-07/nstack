# Append a well-formed row to a show-me-your-work decision log (TSV).
# Usage: log.ps1 <logfile> <phase> <decision> <why> <evidence> <result>
# Same behavior as log.sh, for PowerShell without a POSIX shell.
param(
    [Parameter(Mandatory = $true, Position = 0)][string]$LogFile,
    [Parameter(Mandatory = $true, Position = 1)][string]$Phase,
    [Parameter(Mandatory = $true, Position = 2)][string]$Decision,
    [Parameter(Mandatory = $true, Position = 3)][string]$Why,
    [Parameter(Mandatory = $true, Position = 4)][string]$Evidence,
    [Parameter(Mandatory = $true, Position = 5)][string]$Result
)
$ErrorActionPreference = 'Stop'

$dir = Split-Path -Parent $LogFile
if ($dir -and -not (Test-Path $dir)) { New-Item -ItemType Directory -Force $dir | Out-Null }

$utf8 = New-Object System.Text.UTF8Encoding $false
if (-not (Test-Path $LogFile) -or (Get-Item $LogFile).Length -eq 0) {
    [System.IO.File]::AppendAllText($LogFile, "ts`tphase`tdecision`twhy`tevidence`tresult`n", $utf8)
}

# Keep cells on one line, and quote cells a spreadsheet would run as a formula.
function Clean([string]$v) {
    $v = $v -replace "[`t`r`n]", ' '
    if ($v -match '^[=+\-@]') { return "'" + $v }
    return $v
}

$ts = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
$row = @($ts, (Clean $Phase), (Clean $Decision), (Clean $Why), (Clean $Evidence), (Clean $Result)) -join "`t"
[System.IO.File]::AppendAllText($LogFile, $row + "`n", $utf8)
