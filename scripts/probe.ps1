# Read-only probe for a local FreeLLMAPI router.
# The key is read from $env:FREELLMAPI_KEY and is never printed.

$ErrorActionPreference = "Stop"
$base = "http://127.0.0.1:31415/v1"

if (-not $env:FREELLMAPI_KEY) {
  Write-Output "Set FREELLMAPI_KEY first."
  exit 1
}

$headers = @{ Authorization = "Bearer $env:FREELLMAPI_KEY" }

try {
  $models = Invoke-RestMethod -Uri "$base/models?available=true" -Headers $headers -TimeoutSec 60
  Write-Output ("available_models=" + @($models.data).Count)
} catch {
  Write-Output ("model_list_failed: " + $_.Exception.Message)
}

$variants = @("auto", "auto:smart", "auto:balanced", "auto:reliable", "auto:fast", "auto:cheap", "fusion")
foreach ($m in $variants) {
  $body = @{
    model = $m
    messages = @(@{ role = "user"; content = "Reply with exactly one word: ok" })
    max_tokens = 64
  } | ConvertTo-Json -Depth 6

  try {
    $r = Invoke-WebRequest -Uri "$base/chat/completions" -Method Post `
      -Headers ($headers + @{ "Content-Type" = "application/json" }) `
      -Body $body -TimeoutSec 120
    $via = (@($r.Headers["X-Routed-Via"]) -join ",")
    Write-Output ("{0} | {1} | routed={2}" -f $m, $r.StatusCode, $via)
  } catch {
    Write-Output ("{0} | ERROR | {1}" -f $m, $_.Exception.Message)
  }
}
