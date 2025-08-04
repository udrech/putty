$baseKey = "HKCU:\Software\SimonTatham\PuTTY\Sessions"
$basePath = $PSScriptRoot

$sessionName = $args[0]
if (-not $sessionName) {
    Write-Host "Usage: putty-delete-session.ps1 <session-name>"
    exit 1
}

$sessionPath = Join-Path $basePath $sessionName
if (Test-Path -Path $sessionPath) {
    Remove-Item -Path $sessionPath -Recurse -Force
}

$regPath = "HKCU\Software\SimonTatham\PuTTY\Sessions\$sessionName"

if (Test-Path -Path $regPath) {
    Remove-Item -Path $regPath -Force
}
