@echo off
chcp 437 > nul
:: === Stop zapret (kill winws.exe) ===
if "%~1"=="admin" goto :run
echo Requesting admin rights...
powershell -NoProfile -Command "Start-Process 'cmd.exe' -ArgumentList '/c \"\"%~f0\" admin\"' -Verb RunAs"
exit /b

:run
taskkill /F /IM winws.exe > nul 2>&1
if %errorlevel% equ 0 (echo winws STOPPED - zapret is OFF.) else (echo winws was not running - zapret is already OFF.)
echo WinDivert driver stays loaded but idle - harmless.
echo.
pause
