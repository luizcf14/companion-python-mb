# This script sets various Google Cloud related environment variables.
# Run it in your PowerShell session: .\set_env.ps1

$PROJECT_FILE = "$HOME\project_id.txt"
$API_KEY_FILE = "$HOME\api_key.txt"
$GOOGLE_CLOUD_LOCATION = "us-central1"
$REPO_NAME = "agentverse-repo"

Write-Host "--- Setting Google Cloud Environment Variables ---"

# --- Authentication Check ---
Write-Host "Checking gcloud authentication status..."
gcloud auth print-access-token >$null 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "Error: gcloud is not authenticated." -ForegroundColor Red
    Write-Host "Please log in by running: gcloud auth login" -ForegroundColor Red
    return
}
Write-Host "gcloud is authenticated."

# 1. Check if project file exists
if (-not (Test-Path $PROJECT_FILE)) {
    Write-Host "Error: Project file not found at $PROJECT_FILE" -ForegroundColor Red
    Write-Host "Please create $PROJECT_FILE containing your Google Cloud project ID." -ForegroundColor Red
    return
}

# 2. Set the default gcloud project configuration
$PROJECT_ID_FROM_FILE = (Get-Content $PROJECT_FILE -Raw).Trim()
Write-Host "Setting gcloud config project to: $PROJECT_ID_FROM_FILE"
gcloud config set project "$PROJECT_ID_FROM_FILE" --quiet

# 3. Export PROJECT_ID
$env:PROJECT_ID = (gcloud config get project).Trim()
Write-Host "Exported PROJECT_ID=$env:PROJECT_ID"

# 4. Export PROJECT_NUMBER
$env:PROJECT_NUMBER = (gcloud projects describe $env:PROJECT_ID --format="value(projectNumber)").Trim()
Write-Host "Exported PROJECT_NUMBER=$env:PROJECT_NUMBER"

# 6. Export GOOGLE_CLOUD_PROJECT
$env:GOOGLE_CLOUD_PROJECT = $env:PROJECT_ID
Write-Host "Exported GOOGLE_CLOUD_PROJECT=$env:GOOGLE_CLOUD_PROJECT"

# 9. Export GOOGLE_GENAI_USE_VERTEXAI
$env:GOOGLE_GENAI_USE_VERTEXAI = "TRUE"
Write-Host "Exported GOOGLE_GENAI_USE_VERTEXAI=$env:GOOGLE_GENAI_USE_VERTEXAI"

# 10. Export GOOGLE_CLOUD_LOCATION
$env:GOOGLE_CLOUD_LOCATION = $GOOGLE_CLOUD_LOCATION
Write-Host "Exported GOOGLE_CLOUD_LOCATION=$env:GOOGLE_CLOUD_LOCATION"

# 12. Export REGION
$env:REGION = $GOOGLE_CLOUD_LOCATION
Write-Host "Exported REGION=$env:REGION"

Write-Host "`n--- Environment setup complete ---"
