@echo off
setlocal

:menu
cls
echo ==============================
echo        PowerShell Menu
echo ==============================
echo.
echo 1. Run essential.bat
echo 2. Run gaming.bat
echo 3. Run christitus.bat
echo 4. Run todo.bat
echo 5. Run dotfiles.bat (coming soon)
echo 6. Run defaultWindowsSettings.bat (coming soon)
echo 0. Exit
echo.

set /p choice=Choose an option: 

if "%choice%"=="1" goto essential
if "%choice%"=="2" goto gaming
if "%choice%"=="3" goto christitus
if "%choice%"=="4" goto todo
if "%choice%"=="0" goto exit

echo.
echo Invalid option.
pause
goto menu

:essential
call "%~dp0essential.bat"
pause
goto menu

:gaming
call "%~dp0gaming.bat"
pause
goto menu

:christitus
call "%~dp0christitus.bat"
pause
goto menu

:todo
call "%~dp0todo.bat"
pause
goto menu



:exit
echo Exiting...
exit /b
