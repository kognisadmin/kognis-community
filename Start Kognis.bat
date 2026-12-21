@echo off
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\kognis.ps1" start
if not "start"=="start" pause
