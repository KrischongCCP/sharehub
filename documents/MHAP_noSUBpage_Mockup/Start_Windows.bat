@echo off
cd /d "%~dp0"
where python >nul 2>nul
if %errorlevel%==0 (
  start "" http://localhost:8080/index.html#/en/
  python -m http.server 8080
) else (
  echo Python not found - opening the file directly in your browser.
  start "" "%~dp0index.html"
)
