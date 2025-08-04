
$baseKey = "HKCU:\Software\SimonTatham\PuTTY\Sessions"
$basePath = $PSScriptRoot

# get sessions from the registry
$sessions = Get-ChildItem -Path $baseKey

foreach ($session in $sessions) {
    $sessionName = $session.PSChildName -replace '[\\/:"*?<>|]', '_'

    # create directory with session name if it doesn't exist
    $sessionPath = Join-Path $basePath $sessionName 
    if (-not (Test-Path -Path $sessionPath)) {
        New-Item -ItemType Directory -Path $sessionPath | Out-Null
    }

    $sessionRegFile = Join-Path $sessionPath "$sessionName.reg"

    $regPath = "HKCU\Software\SimonTatham\PuTTY\Sessions\$($session.PSChildName)"

    # export the session to a .reg file
    Write-Host "Exportiere Session '$($session.PSChildName)' nach $sessionRegFile"
    reg export $regPath $sessionRegFile /y

    $lines = Get-Content $sessionRegFile
    $output = @()

    $keepRegexs = @(
        "^Windows Registry Editor"
        "^$"
        "^\[HKEY_CURRENT_USER"
        "^`"HostName"
        "^`"Protocol"
        "^`"PortNumber"
        "^`"UserName"
        "^`"PublicKeyFile"
        "^`"Font"
    )

    # filter lines to keep only relevant ones
    foreach ($line in $lines) {
        foreach ($keepRegex in $keepRegexs) {
            if ($line -match $keepRegex) {
                $output += $line
                break
            }
        }
    }

    Set-Content -Path $sessionRegFile -Value $output
}
