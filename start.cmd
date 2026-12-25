@echo off
setlocal
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo Install Node.js 24 or later and try again.
  pause
  exit /b 1
)
node games\lake-deeds\server.mjs %*
if errorlevel 1 (
  pause
  exit /b 1
)
