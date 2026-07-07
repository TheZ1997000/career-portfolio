@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0.."
echo Portfolio: %CD%

if not exist .git (
    git init -b main
    git remote add origin https://github.com/TheZ1997000/career-portfolio.git
    echo [OK] git init
)

REM 仅本仓库设置作者（不改 global）
git config user.name "EDY" 2>nul
git config user.email "edy@users.noreply.github.com" 2>nul

echo.
echo [1/4] Create GitHub repo if missing...
gh repo create career-portfolio --public --description "Career portfolio: overseas growth analytics projects and resume outputs"
if errorlevel 1 (
    echo      Repo may already exist, continuing...
)

echo.
echo [2/4] git add...
git add -A
git status --short

echo.
echo [3/4] git commit...
git commit -m "Sync career portfolio: 5 projects and resume outputs"
if errorlevel 1 (
    echo      Nothing new to commit or already committed.
)

echo.
echo [4/4] git push...
git branch -M main 2>nul
git push -u origin main
if errorlevel 1 (
    echo.
    echo PUSH FAILED. Check gh auth and network.
    pause
    exit /b 1
)

echo.
echo ========================================
echo  Done: https://github.com/TheZ1997000/career-portfolio
echo ========================================
git log -1 --oneline
pause
