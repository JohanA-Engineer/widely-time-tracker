@echo off
title Widely Social - Servidor Local
cd /d "%~dp0"
echo ==========================================================
echo   Iniciando Servidor Local Widely Social (localhost:8000)
echo ==========================================================
echo.

rem 1. Buscar Python (python o el lanzador py de Windows)
set "PY="
where python >nul 2>nul && python --version >nul 2>nul && set "PY=python"
if not defined PY (
  where py >nul 2>nul && set "PY=py"
)
if not defined PY (
  echo [ERROR] No se encontro Python en este equipo.
  echo Instalalo desde https://www.python.org/downloads/
  echo y marca la casilla "Add python.exe to PATH" durante la instalacion.
  echo.
  pause
  exit /b 1
)

rem 2. Instalar dependencias si faltan (solo la primera vez)
%PY% -c "import fastapi, uvicorn" >nul 2>nul
if errorlevel 1 (
  echo Instalando dependencias por primera vez...
  %PY% -m pip install -r requirements.txt
  if errorlevel 1 (
    echo [ERROR] No se pudieron instalar las dependencias.
    pause
    exit /b 1
  )
)

rem 3. Abrir el navegador unos segundos despues, cuando el servidor ya este arriba
start "" /min cmd /c "timeout /t 4 >nul & start http://localhost:8000"

rem 4. Arrancar el servidor (cierra esta ventana para detenerlo)
%PY% main.py
echo.
echo El servidor se detuvo.
pause
