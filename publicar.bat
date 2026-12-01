@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion
cd /d "%~dp0"

echo ==============================================
echo  Publicar portfolio no GitHub
echo ==============================================
echo.

where git >nul 2>nul
if errorlevel 1 (
  echo [ERRO] Git nao encontrado. Instale em https://git-scm.com/download/win e rode de novo.
  pause & exit /b 1
)

echo Antes de continuar, crie um repositorio VAZIO no GitHub (sem README, sem .gitignore):
echo   https://github.com/new
echo.

set /p GH_USER=Seu usuario do GitHub: 
if "%GH_USER%"=="" ( echo [ERRO] Usuario obrigatorio. & pause & exit /b 1 )

set GH_REPO=portfolio-agentes-autonomos
set /p GH_REPO=Nome do repositorio [%GH_REPO%]: 

set REMOTE=https://github.com/%GH_USER%/%GH_REPO%.git
echo.
echo Remoto: %REMOTE%
echo.

rem Troca os placeholders do README pelo seu usuario e repo (UTF-8 sem BOM)
powershell -NoProfile -Command "$p='README.md'; $t=[IO.File]::ReadAllText($p); $t=$t.Replace('<seu-usuario>','%GH_USER%').Replace('<nome-do-repo>','%GH_REPO%'); [IO.File]::WriteAllText($p,$t,(New-Object Text.UTF8Encoding($false)))"

if not exist ".git" (
  git init || goto :erro
)

git add . || goto :erro
git commit -m "feat: portfolio de Criacao de Agentes Autonomos" || echo (nada novo para commitar, seguindo)
git branch -M main || goto :erro

git remote get-url origin >nul 2>nul
if errorlevel 1 (
  git remote add origin %REMOTE% || goto :erro
) else (
  git remote set-url origin %REMOTE% || goto :erro
)

echo.
echo Enviando para o GitHub (uma janela pode pedir login)...
git push -u origin main || goto :erro

echo.
echo ==============================================
echo  Enviado com sucesso!
echo ==============================================
echo Repositorio: https://github.com/%GH_USER%/%GH_REPO%
echo.
echo Ultimo passo: ative o Pages em
echo   https://github.com/%GH_USER%/%GH_REPO%/settings/pages
echo   Source = GitHub Actions
echo Depois de ~2 min o site fica em:
echo   https://%GH_USER%.github.io/%GH_REPO%/
echo.
pause
exit /b 0

:erro
echo.
echo [ERRO] Algo falhou. Leia a mensagem acima. Causas comuns:
echo  - repositorio nao existe ou nao esta vazio no GitHub
echo  - usuario/nome do repositorio digitado errado
echo  - falha de login (use o login pelo navegador quando a janela abrir)
pause
exit /b 1
