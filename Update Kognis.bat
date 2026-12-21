@echo off
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\kognis.ps1" update
if not "update"=="start" pause
