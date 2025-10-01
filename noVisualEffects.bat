@echo off
REM Batch script to disable Windows transparency effects and window animations
REM Run as the current user (admin not required for these keys)

:: Disable Transparency Effects
REG ADD "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 /f >nul 2>&1
if errorlevel 1 (
    echo ERROR: Failed to disable transparency effects.
) else (
    echo Transparency effects disabled successfully.
)

:: Disable window animations by setting MinAnimate to 0
REG ADD "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d 0 /f >nul 2>&1
if errorlevel 1 (
    echo ERROR: Failed to disable window animations.
) else (
    echo Window animations disabled successfully.
)

REM Refresh system parameters to apply changes
echo Refreshing system settings...
RUNDLL32.EXE user32.dll,UpdatePerUserSystemParameters ,1 ,True

echo.
echo Please sign out and sign back in (or restart) for changes to take full effect.
pause
exit /b 0