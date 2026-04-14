@echo off
title TruthGuard AI Backend Server
echo.
echo  ====================================================
echo   TruthGuard AI - Backend Server Starting...
echo  ====================================================
echo.
echo  [1] Server URL  : http://localhost:8000
echo  [2] Admin Panel : http://localhost:8000/admin
echo  [3] API Docs    : http://localhost:8000/docs
echo.
echo  Press Ctrl+C to stop the server
echo  ====================================================
echo.

cd /d "%~dp0"
python -m uvicorn backend.main:app --reload --host 0.0.0.0 --port 8000

pause
