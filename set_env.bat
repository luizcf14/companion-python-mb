@echo off
:: This script sets various Google Cloud related environment variables.
:: Run it in your Command Prompt session: set_env.bat

set "PROJECT_FILE=%USERPROFILE%\project_id.txt"
set "API_KEY_FILE=%USERPROFILE%\api_key.txt"
set "GOOGLE_CLOUD_LOCATION=us-central1"
set "REPO_NAME=agentverse-repo"

echo --- Setting Google Cloud Environment Variables ---

:: --- Authentication Check ---
echo Checking gcloud authentication status...
gcloud auth print-access-token >nul 2>&1
if errorlevel 1 (
  echo Error: gcloud is not authenticated.
  echo Please log in by running: gcloud auth login
  exit /b 1
)
echo gcloud is authenticated.

:: 1. Check if project file exists
if not exist "%PROJECT_FILE%" (
  echo Error: Project file not found at %PROJECT_FILE%
  echo Please create %PROJECT_FILE% containing your Google Cloud project ID.
  exit /b 1
)

:: 2. Set the default gcloud project configuration
set /p PROJECT_ID_FROM_FILE=<"%PROJECT_FILE%"
echo Setting gcloud config project to: %PROJECT_ID_FROM_FILE%
call gcloud config set project "%PROJECT_ID_FROM_FILE%" --quiet

:: 3. Export PROJECT_ID
for /f "tokens=*" %%i in ('gcloud config get project') do set "PROJECT_ID=%%i"
echo Exported PROJECT_ID=%PROJECT_ID%

:: 4. Export PROJECT_NUMBER
for /f "tokens=*" %%i in ('gcloud projects describe %PROJECT_ID% --format^="value(projectNumber)"') do set "PROJECT_NUMBER=%%i"
echo Exported PROJECT_NUMBER=%PROJECT_NUMBER%

:: 6. Export GOOGLE_CLOUD_PROJECT
set "GOOGLE_CLOUD_PROJECT=%PROJECT_ID%"
echo Exported GOOGLE_CLOUD_PROJECT=%GOOGLE_CLOUD_PROJECT%

:: 9. Export GOOGLE_GENAI_USE_VERTEXAI
set "GOOGLE_GENAI_USE_VERTEXAI=TRUE"
echo Exported GOOGLE_GENAI_USE_VERTEXAI=%GOOGLE_GENAI_USE_VERTEXAI%

:: 10. Export GOOGLE_CLOUD_LOCATION
set "GOOGLE_CLOUD_LOCATION_VAR=%GOOGLE_CLOUD_LOCATION%"
set "GOOGLE_CLOUD_LOCATION=%GOOGLE_CLOUD_LOCATION_VAR%"
echo Exported GOOGLE_CLOUD_LOCATION=%GOOGLE_CLOUD_LOCATION%

:: 12. Export REGION
set "REGION=%GOOGLE_CLOUD_LOCATION_VAR%"
echo Exported REGION=%REGION%

echo.
echo --- Environment setup complete ---
exit /b 0
