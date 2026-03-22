# One-click GitHub push script for URL Shortener Project
param(
    [string]$GitHubUsername = "bilasroy2002-cloud",
    [string]$RepoName = "PROJECT-URL-SHORTENER"
)

Write-Host "========================================" -ForegroundColor Green
Write-Host "URL Shortener - GitHub Push Script" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

# Change to project directory
Set-Location "c:\Users\bilas\Downloads\New folder"
Write-Host "Working directory: $(Get-Location)" -ForegroundColor Cyan
Write-Host ""

# Check Git installation
Write-Host "[1/6] Checking Git installation..." -ForegroundColor Yellow
try {
    $gitVersion = git --version 2>&1
    Write-Host "✓ Git is installed: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Git is not installed!" -ForegroundColor Red
    Write-Host "Please install Git from: https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host "Then run this script again." -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

# Initialize repository
Write-Host ""
Write-Host "[2/6] Initializing Git repository..." -ForegroundColor Yellow
git init
Write-Host "✓ Repository initialized" -ForegroundColor Green

# Add files
Write-Host ""
Write-Host "[3/6] Adding files..." -ForegroundColor Yellow
git add .
Write-Host "✓ Files added" -ForegroundColor Green

# Create commit
Write-Host ""
Write-Host "[4/6] Creating initial commit..." -ForegroundColor Yellow
try {
    git commit -m "Initial commit: URL Shortener - Java Spring Boot Application with H2 Database" 2>&1 | Out-Null
    Write-Host "✓ Initial commit created" -ForegroundColor Green
} catch {
    Write-Host "⚠ Commit failed (maybe already committed?)" -ForegroundColor Yellow
    Write-Host "Continuing..." -ForegroundColor Yellow
}

# Add remote
Write-Host ""
Write-Host "[5/6] Adding remote repository..." -ForegroundColor Yellow
$remoteUrl = "https://github.com/$GitHubUsername/$RepoName.git"
try {
    git remote add origin $remoteUrl 2>&1 | Out-Null
    Write-Host "✓ Remote added: $remoteUrl" -ForegroundColor Green
} catch {
    Write-Host "⚠ Remote already exists or failed to add" -ForegroundColor Yellow
    Write-Host "Continuing..." -ForegroundColor Yellow
}

# Push to GitHub
Write-Host ""
Write-Host "[6/6] Pushing to GitHub..." -ForegroundColor Yellow
Write-Host ""
Write-Host "IMPORTANT: When prompted for authentication:" -ForegroundColor Red
Write-Host "- Username: $GitHubUsername" -ForegroundColor Cyan
Write-Host "- Password: Use your GitHub Personal Access Token (NOT your password)" -ForegroundColor Cyan
Write-Host ""
Write-Host "If you don't have a Personal Access Token:" -ForegroundColor Yellow
Write-Host "1. Go to: https://github.com/settings/tokens" -ForegroundColor Blue
Write-Host "2. Click 'Generate new token (classic)'" -ForegroundColor Blue
Write-Host "3. Select scopes: repo (full control)" -ForegroundColor Blue
Write-Host "4. Copy the token and use it as password" -ForegroundColor Blue
Write-Host ""

try {
    git branch -M main 2>&1 | Out-Null
    $pushResult = git push -u origin main 2>&1

    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Green
        Write-Host "SUCCESS! Project pushed to GitHub!" -ForegroundColor Green
        Write-Host "========================================" -ForegroundColor Green
        Write-Host ""
        Write-Host "View your project at:" -ForegroundColor Cyan
        Write-Host "https://github.com/$GitHubUsername/$RepoName" -ForegroundColor Blue
        Write-Host ""
    } else {
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Red
        Write-Host "PUSH FAILED!" -ForegroundColor Red
        Write-Host "========================================" -ForegroundColor Red
        Write-Host ""
        Write-Host "Error details:" -ForegroundColor Yellow
        Write-Host $pushResult -ForegroundColor Gray
        Write-Host ""
        Write-Host "Possible solutions:" -ForegroundColor Yellow
        Write-Host "1. Check your internet connection" -ForegroundColor White
        Write-Host "2. Verify the repository exists on GitHub" -ForegroundColor White
        Write-Host "3. Make sure your Personal Access Token is correct" -ForegroundColor White
        Write-Host "4. Try creating the repository first: https://github.com/new" -ForegroundColor White
        Write-Host "   Repository name: $RepoName" -ForegroundColor White
        Write-Host ""
    }
} catch {
    Write-Host ""
    Write-Host "Error during push: $($_.Exception.Message)" -ForegroundColor Red
}

Read-Host "Press Enter to exit"