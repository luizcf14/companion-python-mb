# --- Part 1: Set Google Cloud Project ID ---
$API_KEY_FILE = "$HOME\api_key.txt"
Write-Host "--- Setting AI Studio API Key File ---"

$user_api_key = Read-Host "Please enter your AI Studio API Key"

if ([string]::IsNullOrWhiteSpace($user_api_key)) {
    Write-Host "Error: No API KEY was entered." -ForegroundColor Red
    return
}

Write-Host "You entered: $user_api_key"
Set-Content -Path $API_KEY_FILE -Value $user_api_key

if (-not $?) {
    Write-Host "Error: Failed saving your API KEY: $user_api_key." -ForegroundColor Red
    return
}

Write-Host "Successfully saved API KEY."
Write-Host "`n--- Setup complete ---"
