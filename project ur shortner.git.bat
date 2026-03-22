@echo off
REM One-click GitHub push script for URL Shortener Project
echo ========================================
echo URL Shortener - GitHub Push Script
echo ========================================
echo.

cd /d "c:\Users\bilas\Downloads\New folder"

echo [1/6] Checking Git installation...
git --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Git is not installed!
    echo Please install Git from: https://git-scm.com/download/win
    echo Then run this script again.
    pause
    exit /b 1
)
echo [OK] Git is installed

echo.
echo [2/6] Initializing Git repository...
git init
echo [OK] Repository initialized

echo.
echo [3/6] Adding files...
git add .
echo [OK] Files added

echo.
echo [4/6] Creating initial commit...
git commit -m "Initial commit: URL Shortener - Java Spring Boot Application with H2 Database"
if errorlevel 1 (
    echo [WARNING] Commit failed (maybe already committed?)
    echo Continuing...
) else (
    echo [OK] Initial commit created
)

echo.
echo [5/6] Adding remote repository...
git remote add origin https://github.com/bilasroy2002-cloud/PROJECT-URL-SHORTENER.git 2>nul
if errorlevel 1 (
    echo [WARNING] Remote already exists or failed to add
    echo Continuing...
) else (
    echo [OK] Remote added
)

echo.
echo [6/6] Pushing to GitHub...
echo.
echo IMPORTANT: When prompted for authentication:
echo - Username: bilasroy2002-cloud
echo - Password: Use your GitHub Personal Access Token (NOT your password)
echo.
echo If you don't have a Personal Access Token:
echo 1. Go to: https://github.com/settings/tokens
echo 2. Click "Generate new token (classic)"
echo 3. Select scopes: repo (full control)
echo 4. Copy the token and use it as password
echo.

git branch -M main 2>nul
git push -u origin main

if errorlevel 1 (
    echo.
    echo [ERROR] Push failed!
    echo.
    echo Possible solutions:
    echo 1. Check your internet connection
    echo 2. Verify the repository exists on GitHub
    echo 3. Make sure your Personal Access Token is correct
    echo 4. Try creating the repository first: https://github.com/new
    echo.
    echo Repository name: PROJECT-URL-SHORTENER
    echo.
) else (
    echo.
    echo ========================================
    echo SUCCESS! Project pushed to GitHub!
    echo ========================================
    echo.
    echo View your project at:
    echo https://github.com/bilasroy2002-cloud/PROJECT-URL-SHORTENER
    echo.
)

pause
