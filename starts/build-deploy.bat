@echo off
echo ========================================
echo    RUN ALL - API Java Posthaus
echo ========================================
echo Este script executa: BUILD + DEPLOY + START
echo ========================================

echo.
echo [1/3] Executando BUILD...
echo ----------------------------------------
cd /d "%~dp0.."
call starts\build.bat
if %ERRORLEVEL% NEQ 0 (
    echo ERRO: Build falhou!
    pause
    exit /b 1
)

echo.
echo [2/3] Executando DEPLOY...
echo ----------------------------------------
call starts\deploy.bat
if %ERRORLEVEL% NEQ 0 (
    echo ERRO: Deploy falhou!
    pause
    exit /b 1
)