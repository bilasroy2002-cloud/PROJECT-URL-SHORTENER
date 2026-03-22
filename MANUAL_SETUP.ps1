# MANUAL GitHub Push Instructions
# Since automated scripts are having issues, follow these steps:

Write-Host "=== MANUAL GITHUB PUSH INSTRUCTIONS ===" -ForegroundColor Green
Write-Host ""

# Step 1: Install Git
Write-Host "STEP 1: Install Git" -ForegroundColor Yellow
Write-Host "1. Go to: https://git-scm.com/download/win" -ForegroundColor Blue
Write-Host "2. Download and run the installer" -ForegroundColor Blue
Write-Host "3. Use default settings" -ForegroundColor Blue
Write-Host "4. Restart PowerShell/Command Prompt" -ForegroundColor Blue
Write-Host ""

# Step 2: Create GitHub Repository
Write-Host "STEP 2: Create GitHub Repository" -ForegroundColor Yellow
Write-Host "1. Go to: https://github.com/new" -ForegroundColor Blue
Write-Host "2. Repository name: PROJECT-URL-SHORTENER" -ForegroundColor Blue
Write-Host "3. Description: URL Shortener - Java Spring Boot Application" -ForegroundColor Blue
Write-Host "4. Make it Public or Private" -ForegroundColor Blue
Write-Host "5. Click 'Create repository'" -ForegroundColor Blue
Write-Host ""

# Step 3: Push Code
Write-Host "STEP 3: Push Code to GitHub" -ForegroundColor Yellow
Write-Host "Run these commands in PowerShell:" -ForegroundColor Cyan
Write-Host ""
Write-Host 'cd "c:\Users\bilas\Downloads\New folder"' -ForegroundColor White
Write-Host 'git init' -ForegroundColor White
Write-Host 'git add .' -ForegroundColor White
Write-Host 'git config user.name "Your Name"' -ForegroundColor White
Write-Host 'git config user.email "your.email@example.com"' -ForegroundColor White
Write-Host 'git commit -m "Initial commit: URL Shortener Project"' -ForegroundColor White
Write-Host 'git remote add origin https://github.com/bilasroy2002-cloud/PROJECT-URL-SHORTENER.git' -ForegroundColor White
Write-Host 'git branch -M main' -ForegroundColor White
Write-Host 'git push -u origin main' -ForegroundColor White
Write-Host ""

# Step 4: Authentication
Write-Host "STEP 4: Authentication" -ForegroundColor Yellow
Write-Host "When prompted for credentials:" -ForegroundColor Cyan
Write-Host "- Username: bilasroy2002-cloud" -ForegroundColor White
Write-Host "- Password: Your GitHub Personal Access Token" -ForegroundColor White
Write-Host ""
Write-Host "To create a Personal Access Token:" -ForegroundColor Yellow
Write-Host "1. Go to: https://github.com/settings/tokens" -ForegroundColor Blue
Write-Host "2. Click 'Generate new token (classic)'" -ForegroundColor Blue
Write-Host "3. Select scopes: repo (full control)" -ForegroundColor Blue
Write-Host "4. Copy the token (save it!)" -ForegroundColor Blue
Write-Host ""

# Verification
Write-Host "STEP 5: Verify" -ForegroundColor Yellow
Write-Host "After successful push, visit:" -ForegroundColor Cyan
Write-Host "https://github.com/bilasroy2002-cloud/PROJECT-URL-SHORTENER" -ForegroundColor Blue
Write-Host ""

Write-Host "=== ALTERNATIVE: Use GitHub Desktop ===" -ForegroundColor Green
Write-Host "If command line is too complex:" -ForegroundColor Yellow
Write-Host "1. Download GitHub Desktop: https://desktop.github.com" -ForegroundColor Blue
Write-Host "2. Sign in with your GitHub account" -ForegroundColor Blue
Write-Host "3. File -> Add Local Repository" -ForegroundColor Blue
Write-Host "4. Select: c:\Users\bilas\Downloads\New folder" -ForegroundColor Blue
Write-Host "5. Publish to GitHub" -ForegroundColor Blue
Write-Host ""

Read-Host "Press Enter when ready to continue"