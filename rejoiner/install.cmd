@echo off
rem Rejoiner installer: downloads the latest Rejoiner.exe and starts it.
rem Usage: install.cmd [install_dir]   (default C:\Rejoiner)
setlocal
set "DIR=C:\Rejoiner"
if not "%~1"=="" set "DIR=%~1"
set "URL=https://raw.githubusercontent.com/Scripterkaa/Script/main/rejoiner/Rejoiner.exe"
set "TMPF=%DIR%\Rejoiner.exe.download"

echo [rejoiner] install dir: %DIR%
if not exist "%DIR%" mkdir "%DIR%" || (echo [rejoiner] cannot create %DIR% & exit /b 1)

echo [rejoiner] downloading latest Rejoiner.exe ...
curl -fL --retry 3 --retry-delay 2 -o "%TMPF%" "%URL%"
if errorlevel 1 (echo [rejoiner] download FAILED & del /q "%TMPF%" 2>nul & exit /b 1)
for %%A in ("%TMPF%") do if %%~zA LSS 1000000 (echo [rejoiner] downloaded file is too small, aborting & del /q "%TMPF%" & exit /b 1)

tasklist /fi "imagename eq Rejoiner.exe" 2>nul | find /i "Rejoiner.exe" >nul
if not errorlevel 1 (
  echo [rejoiner] stopping running Rejoiner - Roblox windows stay open
  taskkill /f /im Rejoiner.exe >nul 2>&1
  timeout /t 2 /nobreak >nul
)

move /y "%TMPF%" "%DIR%\Rejoiner.exe" >nul
if errorlevel 1 (echo [rejoiner] cannot replace %DIR%\Rejoiner.exe - is it still running? & exit /b 1)

echo [rejoiner] starting %DIR%\Rejoiner.exe
start "" /d "%DIR%" "%DIR%\Rejoiner.exe"
echo [rejoiner] done. Web UI: http://127.0.0.1:7963
endlocal
