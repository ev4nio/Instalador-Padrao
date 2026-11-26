@echo off
chcp 65001 >nul
pushd "%~dp0"
if not exist "%~dp0Installer.ps1" (
    echo Installer.ps1 nao encontrado em "%~dp0".
    pause
    exit /b 1
)
powershell.exe -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0Installer.ps1" %*
if errorlevel 1 pause
popd
