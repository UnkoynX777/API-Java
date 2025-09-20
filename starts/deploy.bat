@echo off
echo ========================================
echo    DEPLOY - API Java Posthaus
echo ========================================

set WILDFLY_HOME=C:\wildfly-37.0.1.Final
set WAR_FILE=target\api-java.war

echo Verificando se o WildFly está rodando...
netstat -an | find "8080" >nul
if %ERRORLEVEL% NEQ 0 (
    echo WildFly não está rodando. Será iniciado automaticamente...
    echo Iniciando WildFly primeiro...
    call starts\start-wildfly.bat
    
    REM Aguarda o WildFly inicializar
    echo Aguardando WildFly inicializar...
    timeout /t 10 /nobreak >nul
    
    REM Verifica novamente se o WildFly está rodando
    netstat -an | find "8080" >nul
    if %ERRORLEVEL% NEQ 0 (
        echo ERRO: Falha ao iniciar o WildFly!
        pause
        exit /b 1
    )
    echo WildFly iniciado com sucesso!
)

echo.
echo Fazendo build do projeto...
cd /d "%~dp0.."
call starts\build.bat

if %ERRORLEVEL% NEQ 0 (
    echo ERRO: Build falhou!
    pause
    exit /b 1
)

echo.
echo Copiando WAR para o diretório de deployment...
if exist "%WAR_FILE%" (
    copy "%WAR_FILE%" "%WILDFLY_HOME%\standalone\deployments\"
    echo.
    echo ========================================
    echo    DEPLOY CONCLUIDO!
    echo ========================================
    echo Aplicação disponível em: http://localhost:8080/api-java/api/
    echo Endpoint de teste: http://localhost:8080/api-java/api/credential/status
    echo.
) else (
    echo ERRO: Arquivo WAR não encontrado: %WAR_FILE%
    pause
    exit /b 1
)