@echo off
title ScamNet Intelligence Backend
echo ==================================================
echo ScamNet Intelligence Backend Service
echo ==================================================

echo Checking Python...
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] python is not in PATH! Trying py...
    py -3.10 --version >nul 2>&1
    if errorlevel 1 (
        echo [ERROR] Python not found on this system. Please install Python 3.10+.
        pause
        exit /b 1
    ) else (
        set PYTHON_CMD=py -3.10
    )
) else (
    set PYTHON_CMD=python
)

echo Using Python command: %PYTHON_CMD%
echo Verifying backend dependencies...
cd backend
%PYTHON_CMD% -m pip install -r requirements.txt
if errorlevel 1 (
    echo [WARNING] Dependency check failed or returned warning. Attempting launch anyway...
)
cd ..

echo Starting FastAPI server on port 8001...
set PYTHONPATH=.
%PYTHON_CMD% -m uvicorn backend.main:app --host 127.0.0.1 --port 8001
