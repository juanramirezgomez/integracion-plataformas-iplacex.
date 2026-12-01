@echo off
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0crear-acceso-directo.ps1"
set "peluditosAccesoExit=%errorlevel%"
pause
exit /b %peluditosAccesoExit%
