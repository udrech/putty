$basePath = $PSScriptRoot
$puttygen = Join-Path $basePath "puttygen.exe"

$sessionPaths = Get-ChildItem -Path $basePath -Directory

# puttygen id_rsa.pem -O private -o id_rsa.ppk

foreach ($sessionPath in $sessionPaths) {
    $pemFile = Get-ChildItem -Path $sessionPath.FullName -Filter "*.pem" -File -ErrorAction SilentlyContinue
    $ppkFile = Get-ChildItem -Path $sessionPath.FullName -Filter "*.ppk" -File -ErrorAction SilentlyContinue

    if ($pemFile -and -not $ppkFile) {
        $pemFilePath = $pemFile.FullName
        $ppkFile = $pemFile.BaseName + ".ppk"
        $ppkFilePath = Join-Path $sessionPath.FullName $ppkFile

        Write-Host "Konvertiere $pemFilePath nach $ppkFilePath"
        & $puttygen $pemFilePath -t rsa -O private -o $ppkFilePath

        if ($LASTEXITCODE -eq 0) {
            Write-Host "Erfolgreich konvertiert: $ppkFilePath"
        } else {
            Write-Host "Fehler bei der Konvertierung von $pemFilePath"
        }
    }
}
