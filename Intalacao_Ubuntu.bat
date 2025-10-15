@echo off
title Instalador do Ubuntu no WSL
color 0a

echo ==============================================
echo      INSTALADOR AUTOMATICO DO UBUNTU NO WSL
echo ==============================================
echo.

:: Verifica se o WSL está disponível
echo Verificando se o WSL está instalado...
wsl --status >nul 2>&1
if %errorlevel% neq 0 (
    echo WSL nao encontrado. Instalando o WSL...
    powershell -Command "wsl --install"
    echo.
    echo Reinicie o computador e execute este script novamente.
    pause
    exit /b
)

:: Lista distros disponíveis
echo Listando distribuicoes disponiveis...
powershell -Command "wsl --list --online"
echo.

:: Pergunta qual distro instalar
set /p DISTRO="Digite o nome da distribuicao (ex: Ubuntu, Ubuntu-22.04): "

if "%DISTRO%"=="" (
    set DISTRO=Ubuntu
)

echo.
echo Instalando a distribuicao %DISTRO%...
powershell -Command "wsl --install -d %DISTRO%"
echo.

echo ==============================================
echo   Instalacao concluida!
echo   Ao abrir pela primeira vez, sera pedido:
echo      - Nome de usuario
echo      - Senha de acesso
echo ==============================================
echo.

echo Deseja abrir o Ubuntu agora? (S/N)
set /p RESP=

if /I "%RESP%"=="S" (
    wsl -d %DISTRO%
) else (
    echo Voce pode abrir o Ubuntu depois com:
    echo     wsl -d %DISTRO%
    echo ou procurar por "%DISTRO%" no Menu Iniciar.
    pause
)
