@echo off
REM Batch script to disable Windows transparency effects and animation effects (more reliable method)
REM Run as administrator

:: Disable Transparency Effects
REG ADD "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 /f
IF ERRORLEVEL 1 (
    echo ERROR: Failed to disable transparency effects.
) ELSE (
    echo Transparency effects disabled successfully.
)

:: Disable Animation Effects via Visual Effects Settings (Performance Options)
REM This disables most UI animations by setting 'VisualFXSetting' to 2 (Adjust for best performance)
REG ADD "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f
IF ERRORLEVEL 1 (
    echo ERROR: Failed to disable animation effects.
) ELSE (
    echo Animation effects disabled successfully.
)

REM Inform the system to refresh settings:
echo Refreshing system settings...
RUNDLL32.EXE user32.dll,UpdatePerUserSystemParameters ,1 ,True

echo.
echo Please sign out and sign back in (or restart) for all changes to take effect.
pause
exit /b 0