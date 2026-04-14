@echo off
title TruthGuard AI — Full Launch
color 0B
cd /d "%~dp0"

echo.
echo  ============================================================
echo    TruthGuard AI — Starting All Services
echo  ============================================================
echo.
echo  [1] Backend API  : http://localhost:8000
echo  [2] Admin Panel  : http://localhost:8000/admin
echo  [3] App (Website): http://localhost:8501
echo.
echo  Both windows will open. Keep them running.
echo  Close THIS window to stop everything.
echo  ============================================================
echo.

:: Kill any leftover processes on these ports first
echo  Clearing ports 8000 and 8501...
for /f "tokens=5" %%p in ('netstat -ano ^| findstr ":8000 " 2^>nul') do (
    taskkill /PID %%p /F >nul 2>&1
)
for /f "tokens=5" %%p in ('netstat -ano ^| findstr ":8501 " 2^>nul') do (
    taskkill /PID %%p /F >nul 2>&1
)
timeout /t 2 /nobreak >nul

echo  Starting Backend (FastAPI)...
start "TruthGuard Backend" cmd /k "cd /d "%~dp0" && python -m uvicorn backend.main:app --host 0.0.0.0 --port 8000"

:: Wait for backend to be ready before starting Streamlit
echo  Waiting for backend to start...
timeout /t 4 /nobreak >nul

echo  Starting Frontend (Streamlit)...
start "TruthGuard Frontend" cmd /k "cd /d "%~dp0" && python -m streamlit run app.py --server.port 8501"

echo.
echo  ============================================================
echo   Both services are running!
echo   Open your browser to: http://localhost:8501
echo   Admin dashboard at  : http://localhost:8000/admin
echo  ============================================================
echo.
echo  Press any key to STOP both services...
pause >nul

:: Cleanup on exit
echo  Stopping all services...
for /f "tokens=5" %%p in ('netstat -ano ^| findstr ":8000 " 2^>nul') do taskkill /PID %%p /F >nul 2>&1
for /f "tokens=5" %%p in ('netstat -ano ^| findstr ":8501 " 2^>nul') do taskkill /PID %%p /F >nul 2>&1
echo  Done. Goodbye!
