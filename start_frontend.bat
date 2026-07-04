@echo off
title ScamNet Intelligence Frontend
echo ==================================================
echo ScamNet Intelligence Frontend Service
echo ==================================================

echo Checking Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js not found! Please install Node.js.
    pause
    exit /b 1
)

cd frontend
if not exist node_modules (
    echo Installing frontend dependencies...
    call npm install
)

echo Starting Vite dev server...
call npm run dev
