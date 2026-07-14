@echo off
title ClipMind AI Launcher
echo ===================================================
echo               CLIPMIND AI STARTUP
echo ===================================================
echo.
echo Launching ClipMind AI Video Clipping SaaS locally...
echo.

:: Refresh Path variables
set "PATH=%SystemRoot%\system32;%SystemRoot%;%SystemRoot%\System32\Wbem;%SystemRoot%\System32\WindowsPowerShell\v1.0\;C:\Program Files\nodejs\;%PATH%"

:: Check if backend virtual environment exists
if not exist "backend\venv\Scripts\python.exe" (
    echo [ERROR] Backend python virtual environment not found.
    echo Please make sure the setup completed successfully.
    pause
    exit /b
)

:: Start Backend FastAPI server in a new window
echo [SYSTEM] Starting Backend API Server...
start "ClipMind AI Backend" cmd /c "echo Launching FastAPI... && title ClipMind AI Backend && backend\venv\Scripts\python.exe backend\run_backend.py"

:: Start Frontend Next.js server in a new window
echo [SYSTEM] Starting Frontend Next.js Dev Server...
start "ClipMind AI Frontend" cmd /c "echo Launching Next.js... && title ClipMind AI Frontend && cd frontend && npm run dev"

echo.
echo ===================================================
echo [SUCCESS] ClipMind AI has been launched!
echo.
echo Frontend URL: http://localhost:3000
echo Backend API:  http://localhost:8000
echo.
echo Keep this window open or close it. The servers will 
echo continue running in their respective command windows.
echo ===================================================
pause
