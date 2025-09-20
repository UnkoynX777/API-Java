@echo off
echo ========================================
echo    BUILD - API Java Posthaus
echo ========================================

REM Tenta usar Maven das variáveis de ambiente primeiro
where mvn >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    set MVN_CMD=mvn
    echo Usando Maven das variáveis de ambiente
) else (
    REM Fallback para Maven do Chocolatey se não encontrar nas variáveis
    set MVN_CMD=C:\ProgramData\chocolatey\lib\maven\apache-maven-3.9.11\bin\mvn.cmd
    echo Maven não encontrado nas variáveis de ambiente, usando Chocolatey
)

echo Limpando projeto...
cd /d "%~dp0.."
call "%MVN_CMD%" clean

echo.
echo Compilando e empacotando...
call "%MVN_CMD%" package

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo    BUILD CONCLUIDO COM SUCESSO!
    echo ========================================
    echo Arquivo WAR gerado: target\api-java.war
    echo.
) else (
    echo.
    echo ========================================
    echo    ERRO NO BUILD!
    echo ========================================
    echo Verifique os logs acima para detalhes.
    echo.
)