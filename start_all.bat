@echo off
title ScamNet Intelligence Launcher
echo ==================================================
echo ScamNet Intelligence Master Launcher
echo ==================================================

echo Launching Backend Service (port 8001)...
start "ScamNet Backend" cmd /c "start_backend.bat"

echo Waiting for backend server to warm up...
timeout /t 3 /nobreak >nul

echo Launching Frontend Service (port 5173)...
start "ScamNet Frontend" cmd /c "start_frontend.bat"

echo Waiting for frontend server to warm up...
timeout /t 3 /nobreak >nul

echo Opening ScamNet Intelligence Dashboard in browser...
start http://localhost:5173

echo ==================================================
echo ScamNet Intelligence services launched.
echo To close them, close their respective command windows.
echo ==================================================
