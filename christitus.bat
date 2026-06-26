@echo off
echo Starting Chris Titus Windows Utility...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-RestMethod christitus.com/win | Invoke-Expression"
pause


