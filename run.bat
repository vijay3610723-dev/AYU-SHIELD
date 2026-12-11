@echo off
title AYU-SHIELD AI Launcher
echo ===================================================
echo   Starting AYU-SHIELD AI: IP-SAKTI Sahayak
echo ===================================================
echo.

cd /d "%~dp0"

echo [1/2] Starting FastAPI Backend on http://127.0.0.1:8000 ...
start "AYU-SHIELD Backend (FastAPI)" cmd /k "call .venv\Scripts\activate.bat && python -m uvicorn backend.app.main:app --host 127.0.0.1 --port 8000 --reload"

echo [2/2] Starting Vite Frontend on http://localhost:5173 ...
start "AYU-SHIELD Frontend (Vite)" cmd /k "cd frontend && npm run dev"

echo.
echo Both servers started in background windows!
echo - Frontend Web UI: http://localhost:5173
echo - Backend API Docs: http://127.0.0.1:8000/docs
echo.
timeout /t 3 >nul
start http://localhost:5173
