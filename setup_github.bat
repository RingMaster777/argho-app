@echo off
REM Argho - GitHub Setup Script
REM This script helps you push your project to GitHub

echo.
echo ========================================
echo    Argho - GitHub Setup Script
echo ========================================
echo.

REM Check if Git is installed
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Git is not installed!
    echo Please install Git from: https://git-scm.com/download/win
    pause
    exit /b 1
)

echo [1] Initializing Git repository...
git init

echo [2] Adding all files...
git add .

echo [3] Creating initial commit...
git commit -m "Initial commit - ChemTrack Flutter app"

echo [4] Renaming branch to main...
git branch -M main

echo.
echo ========================================
echo NEXT STEPS:
echo ========================================
echo.
echo 1. Go to https://github.com/new
echo 2. Create a new repository named "argho"
echo 3. Keep it PUBLIC for free builds
echo 4. Copy the repository URL
echo.
echo 5. Run these commands (replace YOUR_USERNAME):
echo    git remote add origin https://github.com/YOUR_USERNAME/chemtrack.git
echo    git push -u origin main
echo.
echo 6. Go to your repository Actions tab
echo 7. Watch Android and iOS builds complete!
echo.
pause
