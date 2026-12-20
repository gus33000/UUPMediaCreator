@echo off
rem Lanzador Windows para Ubuntu / Debian (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0uupmediacreator-lin.ps1" %*
exit /b %ERRORLEVEL%
