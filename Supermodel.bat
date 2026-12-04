@echo off
title Lancement de Supermodel UI...

:: Lance le script PowerShell situé dans le même dossier sans blocage de stratégie d'exécution
powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%~dp0Supermodel.ps1"
