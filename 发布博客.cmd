@echo off
cd /d "%~dp0"
powershell -ExecutionPolicy Bypass -File ".\tools\publish.ps1"
pause
