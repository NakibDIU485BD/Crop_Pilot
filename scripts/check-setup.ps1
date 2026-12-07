$tools = @("node", "npm", "git")
$missing = @()

foreach ($tool in $tools) {
    if (Get-Command $tool -ErrorAction SilentlyContinue) {
        Write-Host "$tool is installed."
    } else {
        Write-Host "$tool is missing."
        $missing += $tool
    }
}

if ($missing.Count -gt 0) {
    Write-Host "Please install the missing tools."
    exit 1
}

Write-Host "Development environment is ready."
