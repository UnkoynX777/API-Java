@echo off
echo ========================================
echo    INICIANDO WILDFLY EM MODO DEBUG
echo ========================================

set WILDFLY_HOME=C:\wildfly-37.0.1.Final

echo Verificando se o WildFly já está rodando...
netstat -an | find "8080" >nul
if %ERRORLEVEL% EQU 0 (
    echo AVISO: WildFly já está rodando na porta 8080!
    echo Fechando processo atual para reiniciar...
    
    REM Mata todos os processos Java que contenham "wildfly" ou "standalone"
    echo Procurando processos WildFly...
    for /f "tokens=2,9" %%i in ('tasklist /v /fo csv ^| find "java.exe"') do (
        echo Verificando processo PID: %%i - %%j
        echo %%j | find /i "wildfly" >nul
        if not errorlevel 1 (
            echo Finalizando processo WildFly PID: %%i
            taskkill /pid %%i /f /t >nul 2>&1
        ) else (
            echo %%j | find /i "standalone" >nul
            if not errorlevel 1 (
                echo Finalizando processo Standalone PID: %%i
                taskkill /pid %%i /f /t >nul 2>&1
            )
        )
    )
    
    REM Método alternativo: mata por linha de comando
    echo Finalizando processos por linha de comando...
    wmic process where "name='java.exe' and commandline like '%%standalone%%'" delete >nul 2>&1
    wmic process where "name='java.exe' and commandline like '%%wildfly%%'" delete >nul 2>&1
    
    REM Aguarda mais tempo para garantir que o processo foi finalizado
    echo Aguardando finalização completa...
    timeout /t 5 /nobreak >nul
    
    REM Verifica se ainda há processos na porta 8080
    netstat -an | find "8080" >nul
    if %ERRORLEVEL% EQU 0 (
        echo AVISO: Ainda há processo na porta 8080. Tentando finalizar...
        for /f "tokens=5" %%a in ('netstat -ano ^| find "8080" ^| find "LISTENING"') do (
            echo Finalizando processo na porta 8080 PID: %%a
            taskkill /pid %%a /f /t >nul 2>&1
        )
        timeout /t 2 /nobreak >nul
    )
    
    echo Processo anterior finalizado.
)

echo.
echo Iniciando WildFly em modo debug...
echo Debug port: 8787
echo Management port: 9990
echo HTTP port: 8080
echo.
echo Para conectar o debugger:
echo - Host: localhost
echo - Port: 8787
echo.

cd /d "%WILDFLY_HOME%"
call bin\standalone.bat --debug

pause