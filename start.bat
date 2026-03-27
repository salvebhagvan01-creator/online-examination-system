@echo off
echo ============================================
echo   Online Examination System - Starting...
echo ============================================
echo.

:: Open frontend in default browser
echo Opening frontend...
start "" "%~dp0index.html"

:: Start backend
cd /d "%~dp0backend"

:: Check if node_modules exists
if not exist "node_modules" (
    echo Installing dependencies...
    call npm install
    echo.
)

echo Starting server...
echo.
echo Admin Login:   admin / admin123
echo Student Login: john  / student123
echo.
echo ============================================
node server.js
pause
