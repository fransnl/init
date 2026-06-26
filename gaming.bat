@echo off
setlocal enabledelayedexpansion

echo ===Updating sources===

set packages[0]=Valve.Steam
set packages[1]=EpicGames.EpicGamesLauncher
set packages[2]=RiotGames.LeagueOfLegends.EUW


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
