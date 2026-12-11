@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ============================================
echo  Subir proyecto NKM a GitHub
echo  Repo: https://github.com/ichigo34/NKM-DICIEMBRE--ASSITEN
echo ============================================
echo.

where git >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Git no esta instalado.
  echo Descargalo de https://git-scm.com/download/win , instalalo y vuelve a ejecutar este archivo.
  pause
  exit /b 1
)

if exist ".env" echo [OK] Se encontro .env - NO se subira ^(esta en .gitignore^).

if not exist ".git" (
  git init -b main
  git remote add origin https://github.com/ichigo34/NKM-DICIEMBRE--ASSITEN.git
)

git config user.name >nul 2>nul || git config user.name "ichigo34"
git config user.email >nul 2>nul || git config user.email "ichigo34@users.noreply.github.com"

git add -A
git commit -m "Proyecto de asistencia preparado para Cloudflare Workers + Containers"

echo.
echo Uniendo con el contenido que ya existe en GitHub...
git fetch origin main
git merge origin/main --allow-unrelated-histories -X ours -m "Unir con repositorio remoto"

echo.
echo Subiendo... ^(si se abre una ventana de GitHub, inicia sesion con tu cuenta^)
git push -u origin main
if errorlevel 1 (
  echo.
  echo [ERROR] No se pudo subir. Revisa el mensaje de arriba.
  pause
  exit /b 1
)

echo.
echo ============================================
echo  LISTO. Codigo subido a GitHub.
echo  Siguiente paso: desplegar en Cloudflare ^(ver README.md^)
echo ============================================
pause
