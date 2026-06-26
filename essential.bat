@echo off
setlocal enabledelayedexpansion

echo ===Updating sources===

set packages[0]=Microsoft.PowerToys
set packages[1]=Zen-Team.Zen-Browser
set packages[2]=7zip.7zip
set packages[3]=Google.Chrome
set packages[4]=Devolutions.UniGetUI
set packages[5]=Discord.Discord
set packages[6]=LibreHardwareMonitor.LibreHardwareMonitor
set packages[7]=aristocratos.btop4win

for /L %%i in (0,1,5) do (
    set package=!packages[%%i]!

    echo Attempting to install !package!...

    winget install --id !package! --accept-package-agreements --accept-source-agreements

    if !errorlevel! equ 0 (
        echo Successfully installed !package!
    ) else (
        echo Failed to install !package! Exit Code: !errorlevel!
    )

    echo.
)

echo ===Installations are done===
pause
endlocal
