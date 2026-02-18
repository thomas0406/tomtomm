@echo off
REM Simple HTTP Server untuk Diary Web
REM Buka browser ke http://localhost:8000 atau IP address di network

cd /d "%~dp0"

echo.
echo ========================================
echo   DIARY WEB - Local Server
echo ========================================
echo.
echo Mencari Node.js atau Python...
echo.

REM Check if Node.js exists
where node >nul 2>nul
if %errorlevel% equ 0 (
    echo [OK] Node.js ditemukan!
    echo Menginstall http-server...
    npm install -g http-server >nul 2>nul
    echo.
    echo Starting server...
    http-server -p 8000 -o index.html
    goto end
)

REM Fallback: Try Python
where python >nul 2>nul
if %errorlevel% equ 0 (
    echo [OK] Python ditemukan!
    echo.
    echo Starting server...
    python -m http.server 8000
    goto end
)

REM Fallback: Try Python3
where python3 >nul 2>nul
if %errorlevel% equ 0 (
    echo [OK] Python3 ditemukan!
    echo.
    echo Starting server...
    python3 -m http.server 8000
    goto end
)

REM No server found
echo.
echo [ERROR] Tidak ada Python atau Node.js di sistem!
echo.
echo SOLUSI:
echo 1. Install Python dari: https://www.python.org/downloads/
echo 2. Atau install Node.js dari: https://nodejs.org/
echo.
echo Setelah install, jalankan script ini lagi.
echo.
pause
goto end

:end
echo.
echo Server dihentikan.
pause
