@echo off
setlocal EnableExtensions

rem Clears Roblox Studio temporary image/HTTP caches so thumbnails and images are re-downloaded.
rem Close Roblox Studio before running. No administrator rights required.

set "RBX_TEMP=%TEMP%\Roblox"
set "WV=%LOCALAPPDATA%\Roblox\RobloxStudio\WebView2\EBWebView"

tasklist /fi "imagename eq RobloxStudioBeta.exe" 2>nul | find /i "RobloxStudioBeta.exe" >nul
if not errorlevel 1 (
    echo [ERROR] Roblox Studio is still running.
    echo Close Roblox Studio completely, then run this file again.
    echo.
    pause
    exit /b 1
)

echo Clearing Studio temp cache...
if exist "%RBX_TEMP%" (
    for /d %%D in ("%RBX_TEMP%\*") do rd /s /q "%%D" >nul 2>&1
    del /f /q "%RBX_TEMP%\*.tmp" >nul 2>&1
)

echo Clearing WebView2 cache...
for %%D in (
    "%WV%\Default\Cache"
    "%WV%\Default\Code Cache"
    "%WV%\GPUPersistentCache"
    "%WV%\ShaderCache"
    "%WV%\Default\Service Worker\CacheStorage"
) do (
    if exist "%%~D" rd /s /q "%%~D" >nul 2>&1
)

ipconfig /flushdns >nul 2>&1

echo.
echo Done. Cache cleared and DNS cache flushed.
echo Start Roblox Studio and open the Start Page / Toolbox again.
echo.
pause
exit /b 0
