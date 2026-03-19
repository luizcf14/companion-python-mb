@echo off
setlocal

:: --- Part 1: Set Google Cloud Project ID ---
set "PROJECT_FILE=%USERPROFILE%\project_id.txt"
echo --- Setting Google Cloud Project ID File ---

set /p user_project_id="Please enter your Google Cloud project ID: "

if "%user_project_id%"=="" (
  echo Error: No project ID was entered.
  exit /b 1
)

echo You entered: %user_project_id%
echo %user_project_id%> "%PROJECT_FILE%"

if errorlevel 1 (
  echo Error: Failed saving your project ID: %user_project_id%.
  exit /b 1
)

echo Successfully saved project ID.
echo.
echo --- Setup complete ---
exit /b 0
