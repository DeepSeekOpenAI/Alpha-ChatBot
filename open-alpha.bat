@echo off
echo Starting Alpha...
cd /d "C:\Users\Admin\Downloads"

:: Kill any old server on port 8080
for /f "tokens=5" %%a in ('netstat -aon ^| find ":8080"') do taskkill /F /PID %%a >nul 2>&1

:: Start Python server in background
start "" /B python -m http.server 8080

:: Wait for server to start
timeout /t 2 >nul

:: Open in Chrome
start "" "C:\Program Files\Google\Chrome\Application\chrome.exe" "http://localhost:8080/alpha.html"

echo Alpha is running at http://localhost:8080/alpha.html
