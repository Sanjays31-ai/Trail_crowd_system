@echo off
title CrowdSense — Starting Backend
echo.
echo  ================================================
echo    CrowdSense Real-Time Crowd Intelligence
echo  ================================================
echo.
echo  [1/2] Starting FastAPI backend on port 8000...
echo.

cd /d "%~dp0backend"
start "CrowdSense Backend" python -m uvicorn main:app --host 127.0.0.1 --port 8000

echo  Waiting for server to start...
timeout /t 3 /nobreak > nul

echo.
echo  [2/2] Opening dashboard in default browser...
start "" "%~dp0frontend\index.html"

echo.
echo  ================================================
echo  Backend  : http://127.0.0.1:8000
echo  Dashboard: frontend/index.html
echo  Stats API: http://127.0.0.1:8000/stats
echo  ================================================
echo.
pause
