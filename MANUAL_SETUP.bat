@echo off
echo === MANUAL GITHUB PUSH INSTRUCTIONS ===
echo.
echo STEP 1: Install Git
echo 1. Go to: https://git-scm.com/download/win
echo 2. Download and run the installer
echo 3. Use default settings
echo 4. Restart Command Prompt
echo.
echo STEP 2: Create GitHub Repository
echo 1. Go to: https://github.com/new
echo 2. Repository name: PROJECT-URL-SHORTENER
echo 3. Description: URL Shortener - Java Spring Boot Application
echo 4. Make it Public or Private
echo 5. Click 'Create repository'
echo.
echo STEP 3: Push Code to GitHub
echo Run these commands in Command Prompt:
echo.
echo cd "c:\Users\bilas\Downloads\New folder"
echo git init
echo git add .
echo git config user.name "Your Name"
echo git config user.email "your.email@example.com"
echo git commit -m "Initial commit: URL Shortener Project"
echo git remote add origin https://github.com/bilasroy2002-cloud/PROJECT-URL-SHORTENER.git
echo git branch -M main
echo git push -u origin main
echo.
echo STEP 4: Authentication
echo When prompted for credentials:
echo - Username: bilasroy2002-cloud
echo - Password: Your GitHub Personal Access Token
echo.
echo To create a Personal Access Token:
echo 1. Go to: https://github.com/settings/tokens
echo 2. Click 'Generate new token (classic)'
echo 3. Select scopes: repo (full control)
echo 4. Copy the token (save it!)
echo.
echo STEP 5: Verify
echo After successful push, visit:
echo https://github.com/bilasroy2002-cloud/PROJECT-URL-SHORTENER
echo.
echo === ALTERNATIVE: Use GitHub Desktop ===
echo If command line is too complex:
echo 1. Download GitHub Desktop: https://desktop.github.com
echo 2. Sign in with your GitHub account
echo 3. File -^> Add Local Repository
echo 4. Select: c:\Users\bilas\Downloads\New folder
echo 5. Publish to GitHub
echo.
pause