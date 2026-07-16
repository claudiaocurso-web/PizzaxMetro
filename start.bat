@echo off
title Pizza x Metro - Servidor & Acceso Directo
echo ===================================================
echo     INICIANDO APLICACION - PIZZA X METRO PREMIUM
echo ===================================================
echo.

where node >nul 2>nul
if %errorlevel%==0 (
    echo [INFO] Se detecto Node.js instalado. Iniciando servidor local HTTP...
    start http://localhost:3000
    node server.js
) else (
    echo [ADVERTENCIA] Node.js no esta instalado en el sistema.
    echo [INFO] Abriendo la aplicacion directamente desde el navegador (file://)...
    echo.
    start explorer "%~dp0index.html"
)
pause
