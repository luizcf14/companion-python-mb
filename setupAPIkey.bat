@echo off
setlocal

:: --- Part 1: Set Google Cloud Project ID ---
set "API_KEY_FILE=%USERPROFILE%\api_key.txt"
echo --- Setting AI Studio API Key File ---

set /p user_api_key="Please enter your AI Studio API Key: "

if "%user_api_key%"=="" (
  echo Error: No API KEY was entered.
  exit /b 1
)

echo You entered: %user_api_key%
echo %user_api_key%> "%API_KEY_FILE%"

if errorlevel 1 (
  echo Error: Failed saving your API KEY: %user_api_key%.
  exit /b 1
)

echo Successfully saved API KEY.
echo.
echo --- Setup complete ---
exit /b 0
