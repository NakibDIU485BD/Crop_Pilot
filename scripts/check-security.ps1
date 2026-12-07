if (!(Get-Command npm -ErrorAction SilentlyContinue)) {
    Write-Host "Error: npm is not installed."
    exit 1
}

Write-Host "Checking dependency security..."

npm audit

exit $LASTEXITCODE
