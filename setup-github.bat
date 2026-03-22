@echo off
REM GitHub Setup Script for URL Shortener Project
setlocal enabledelayedexpansion

echo.
echo ========================================
echo GitHub Setup for URL Shortener Project
echo ========================================
echo.

REM Check if Git is installed
git --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Git is not installed or not in PATH
    echo Please install Git from https://git-scm.com
    echo.
    pause
    exit /b 1
)

echo [OK] Git is installed

REM Initialize Git repository
echo.
echo Initializing repository...
git init
echo [OK] Repository initialized

REM Add all files
echo.
echo Adding files to Git...
git add .
echo [OK] Files added

REM Configure user if needed
git config --global user.name >nul 2>&1
if errorlevel 1 (
    echo.
    echo GitHub user configuration required
    set /p userName="Enter your GitHub username: "
    set /p userEmail="Enter your GitHub email: "
    git config --global user.name "!userName!"
    git config --global user.email "!userEmail!"
    echo [OK] Git user configured
)

REM Create initial commit
echo.
echo Creating initial commit...
git commit -m "Initial commit: URL Shortener project - Java Spring Boot with H2 Database"
echo [OK] Initial commit created

REM Add remote
echo.
echo Adding remote repository...
set GITHUB_USER=bilasroy2002-cloud
set REPO_NAME=PROJECT-URL-SHORTENER
git remote add origin https://github.com/%GITHUB_USER%/%REPO_NAME%.git
echo [OK] Remote added: https://github.com/%GITHUB_USER%/%REPO_NAME%.git

REM Summary
echo.
echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo Next Steps:
echo.
echo 1. Create repository on GitHub:
echo    https://github.com/new
echo.
echo 2. Use repository name: %REPO_NAME%
echo.
echo 3. After creating repository, run:
echo    git branch -M main
echo    git push -u origin main
echo.
echo 4. When prompted, enter your GitHub credentials
echo.
pause
