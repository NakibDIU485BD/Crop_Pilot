if (!(Test-Path ".env")) {
    Write-Host "Error: .env file is missing."
    exit 1
}

if (!(Test-Path ".env.example")) {
    Write-Host "Error: Environment template is missing."
    exit 1
}

$missing = @()

Get-Content .env.example | ForEach-Object {
    if ($_ -match '^([A-Za-z_][A-Za-z0-9_]*)=') {
        $key = $Matches[1]
        if (!(Get-Content .env | Where-Object {
            $_ -match "^$key=\s*\S+"
        })) {
            $missing += $key
        }
    }
}

if ($missing.Count -gt 0) {
    Write-Host "Missing variables: $missing"
    exit 1
}

Write-Host "Environment configuration is ready."
