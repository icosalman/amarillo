# push_master_snippet.ps1
# Reads WP_USER & WP_APP_PASS from ..\.env and deploys v2_master_snippets.php to WordPress Code Snippets API.

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent $PSScriptRoot
$envFile = Join-Path $repoRoot ".env"

if (-not (Test-Path $envFile)) {
    Write-Error "Missing $envFile. Create .env with WP_USER and WP_APP_PASS first."
    exit 1
}

$envVars = @{}
Get-Content $envFile | ForEach-Object {
    $line = $_.Trim()
    if ($line -and -not $line.StartsWith("#") -and $line.Contains("=")) {
        $parts = $line.Split("=", 2)
        $envVars[$parts[0].Trim()] = $parts[1].Trim()
    }
}

$WpUser = $envVars["WP_USER"]
$WpAppPass = $envVars["WP_APP_PASS"]
if (-not $WpUser -or -not $WpAppPass) {
    Write-Error "WP_USER or WP_APP_PASS missing in $envFile."
    exit 1
}

$baseUrl = "https://amarilloroofingcontractor.com"
$auth = [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes("${WpUser}:${WpAppPass}"))
$headers = @{
    Authorization  = "Basic $auth"
    "Content-Type" = "application/json; charset=utf-8"
}

Write-Output "1. Authenticating with WordPress REST API..."
$me = Invoke-RestMethod -Uri "$baseUrl/wp-json/wp/v2/users/me" -Headers @{ Authorization = "Basic $auth" }
Write-Output "   Authenticated as: $($me.name) (ID: $($me.id))"

Write-Output "2. Reading local v2_master_snippets.php (UTF-8)..."
$masterPath = Join-Path $PSScriptRoot "v2_master_snippets.php"
$masterPhp = [System.IO.File]::ReadAllText($masterPath, [System.Text.Encoding]::UTF8)
$masterPhp = $masterPhp -replace '^<\?php\s*', ''

Write-Output "3. Updating Code Snippets Master Engine..."
$existingSnips = Invoke-RestMethod -Uri "$baseUrl/wp-json/code-snippets/v1/snippets" -Headers @{ Authorization = "Basic $auth" }
$masterName = "Amarillo V2 Master Engine (Header, Footer, Schema, Meta, CRO)"
$foundMaster = $existingSnips | Where-Object { $_.name -eq $masterName } | Select-Object -First 1

$payload = @{
    name   = $masterName
    code   = $masterPhp
    active = $true
} | ConvertTo-Json -Depth 5
$payloadBytes = [System.Text.Encoding]::UTF8.GetBytes($payload)

if ($foundMaster) {
    $res = Invoke-RestMethod -Uri "$baseUrl/wp-json/code-snippets/v1/snippets/$($foundMaster.id)" -Method Post -Headers $headers -Body $payloadBytes
    Write-Output "   Updated Master Snippet ID $($res.id) successfully!"
} else {
    $res = Invoke-RestMethod -Uri "$baseUrl/wp-json/code-snippets/v1/snippets" -Method Post -Headers $headers -Body $payloadBytes
    Write-Output "   Created Master Snippet ID $($res.id) successfully!"
}

Write-Output "4. Purging LiteSpeed & WordPress caches via authenticated REST endpoint..."
try {
    $purge = Invoke-RestMethod -Uri "$baseUrl/wp-json/arc/v1/purge-cache" -Method Post -Headers @{ Authorization = "Basic $auth" }
    Write-Output "   Cache purged: $($purge.purged) at $($purge.timestamp)"
} catch {
    Write-Warning "   Cache purge endpoint not ready yet (will work on next run): $($_.Exception.Message)"
}
Write-Output "5. Deployment complete!"
