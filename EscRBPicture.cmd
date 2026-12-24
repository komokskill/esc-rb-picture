@echo off
setlocal EnableExtensions

rem ============================================================
rem  Esc RB Picture - Roblox image CDN fix for Windows
rem  No PowerShell required. Run as Administrator.
rem  Usage:
rem    EscRBPicture.cmd        - apply fix
rem    EscRBPicture.cmd undo   - remove only this fix's entries
rem ============================================================

set "HOSTS=%SystemRoot%\System32\drivers\etc\hosts"
set "BACKUP=%HOSTS%.roblox-image-fix-backup"
set "CLEAN=%TEMP%\roblox_hosts_clean.tmp"
rem Marker is kept stable so older installs can also be undone.
set "MARKER=# RobloxImageFix: tr.rbxcdn.com"

fltmc >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Administrator rights are required.
    echo Right-click EscRBPicture.cmd and choose "Run as administrator".
    echo.
    pause
    exit /b 1
)

if not exist "%HOSTS%" (
    echo [ERROR] hosts file not found: "%HOSTS%"
    echo.
    pause
    exit /b 1
)

if not exist "%BACKUP%" copy /y "%HOSTS%" "%BACKUP%" >nul

findstr /v /c:"%MARKER%" "%HOSTS%" > "%CLEAN%"
if errorlevel 1 type nul > "%CLEAN%"

attrib -r "%HOSTS%" >nul 2>&1
copy /y "%CLEAN%" "%HOSTS%" >nul
if errorlevel 1 goto :writefail
del "%CLEAN%" >nul 2>&1

if /i "%~1"=="undo" goto :done
if /i "%~1"=="-undo" goto :done

>>"%HOSTS%" echo.
>>"%HOSTS%" echo %MARKER% - do not edit manually
>>"%HOSTS%" echo 18.64.211.78 tr.rbxcdn.com %MARKER%
>>"%HOSTS%" echo 18.64.211.88 tr.rbxcdn.com %MARKER%
>>"%HOSTS%" echo 18.64.211.103 tr.rbxcdn.com %MARKER%
>>"%HOSTS%" echo 18.64.211.77 tr.rbxcdn.com %MARKER%

:done
ipconfig /flushdns >nul 2>&1
echo.
echo Esc RB Picture: done. DNS cache cleared.
echo Hosts backup: "%BACKUP%"
echo Close Roblox / Roblox Studio completely in Task Manager and start it again.
echo.
pause
exit /b 0

:writefail
del "%CLEAN%" >nul 2>&1
echo.
echo [ERROR] Could not write to "%HOSTS%".
echo The file may be locked by antivirus or another program.
echo.
pause
exit /b 1
