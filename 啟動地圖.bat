@echo off
chcp 65001 >nul
cd /d %~dp0web
if "%1"=="waitopen" goto waitopen

where python >nul 2>nul
if errorlevel 1 goto nopython

start /min cmd /c "%~f0" waitopen
echo ============================================
echo   Starting the map server, please wait...
echo   Once ready, this window will show a message
echo   and your browser should open automatically.
echo.
echo   If the browser does not open by itself,
echo   manually open this link in your browser:
echo   http://localhost:8080
echo ============================================
echo.
python -m http.server 8080
pause
exit /b

:waitopen
set cnt=0
:waitloop
curl -s -o nul http://localhost:8080/
if not errorlevel 1 goto opennow
set /a cnt+=1
if %cnt% GEQ 40 goto giveup
ping -n 2 127.0.0.1 >nul
goto waitloop

:opennow
start http://localhost:8080
exit /b

:giveup
exit /b

:nopython
echo Python not found. Please install Python first: https://www.python.org/downloads/
pause
exit /b
