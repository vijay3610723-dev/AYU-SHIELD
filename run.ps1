Write-Host "===================================================" -ForegroundColor Cyan
Write-Host "  Starting AYU-SHIELD AI (Backend + Frontend)" -ForegroundColor Green
Write-Host "===================================================" -ForegroundColor Cyan

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path

# 1. Start Backend
Write-Host "[1/2] Starting FastAPI Backend on http://127.0.0.1:8000 ..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$projectRoot'; & '.\.venv\Scripts\Activate.ps1'; python -m uvicorn backend.app.main:app --host 127.0.0.1 --port 8000 --reload"

# 2. Start Frontend
Write-Host "[2/2] Starting Vite Frontend on http://localhost:5173 ..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$projectRoot\frontend'; npm run dev"

Write-Host "`nBoth services launched!" -ForegroundColor Green
Write-Host "Opening http://localhost:5173 in browser..." -ForegroundColor Cyan

Start-Sleep -Seconds 3
Start-Process "http://localhost:5173"
