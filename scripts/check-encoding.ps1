$bytes = [System.IO.File]::ReadAllBytes(
    (Resolve-Path "package.json").Path
)

if ($bytes.Length -ge 3 -and
    $bytes[0] -eq 239 -and
    $bytes[1] -eq 187 -and
    $bytes[2] -eq 191) {
    Write-Host "Error: UTF-8 BOM detected."
    exit 1
}

Write-Host "Package JSON encoding is valid."
