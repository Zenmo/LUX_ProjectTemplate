@echo off
setlocal

call "%~dp0backend\gradlew.bat" -p "%~dp0backend" runDataAssemblerProjectTemplate
set "RC=%ERRORLEVEL%"

echo.
if "%RC%"=="0" (
  echo [run-DataAssembler-LUX_ProjectTemplate] Done.
) else (
  echo [run-DataAssembler-LUX_ProjectTemplate] Stopped with exit code %RC%. The message above says what went wrong.
)
echo.
pause

exit /b %RC%
