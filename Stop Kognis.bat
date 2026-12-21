@echo off
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\kognis.ps1" stop
if not "stop"=="start" pause
