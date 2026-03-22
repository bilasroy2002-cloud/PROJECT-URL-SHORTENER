# GitHub Setup Script for URL Shortener Project
param(
    [string]$GitHubUsername = "bilasroy2002-cloud",
    [string]$RepoName = "PROJECT-URL-SHORTENER"
)

# Convert repo name to lowercase and replace spaces
$RepoName = $RepoName -replace " ", "-"

Write-Host "========================================" -ForegroundColor Green
Write-Host "GitHub Setup Script for URL Shortener" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

# Check if Git is installed
Write-Host "Checking Git installation..." -ForegroundColor Yellow
$gitCheck = git --version 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Git is installed: $gitCheck" -ForegroundColor Green
} else {
    Write-Host "✗ Git is not installed. Please install Git from https://git-scm.com" -ForegroundColor Red
    Write-Host "After installing Git, run this script again." -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "Setting up repository..." -ForegroundColor Yellow

# Initialize Git repository
git init
Write-Host "✓ Git repository initialized" -ForegroundColor Green

# Remove the original jar file to avoid bloated repo
if (Test-Path "target\url-shortener-1.0.0.jar.original") {
    Remove-Item "target\url-shortener-1.0.0.jar.original" -Force
}

# Add all files
git add .
Write-Host "✓ All files added to Git" -ForegroundColor Green

# Configure Git user (if not already configured)
$gitName = git config --global user.name 2>/dev/null
$gitEmail = git config --global user.email 2>/dev/null

if (-not $gitName -or -not $gitEmail) {
    Write-Host ""
    Write-Host "Git user configuration required" -ForegroundColor Yellow
    Write-Host "Enter your Git user name (used for commits):"
    $userName = Read-Host
    Write-Host "Enter your Git email (used for commits):"
    $userEmail = Read-Host
    
    git config --global user.name "$userName"
    git config --global user.email "$userEmail"
    Write-Host "✓ Git user configured" -ForegroundColor Green
}

# Create initial commit
git commit -m "Initial commit: URL Shortener project with Java Spring Boot and H2 database"
Write-Host "✓ Initial commit created" -ForegroundColor Green

# Add remote repository
$remoteUrl = "https://github.com/$GitHubUsername/$RepoName.git"
git remote add origin $remoteUrl
Write-Host "✓ Remote repository added: $remoteUrl" -ForegroundColor Green

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "Next Steps:" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "1. Go to GitHub and create a new repository:" -ForegroundColor Cyan
Write-Host "   https://github.com/new" -ForegroundColor Blue
Write-Host ""
Write-Host "2. Use these settings:" -ForegroundColor Cyan
Write-Host "   Repository name: $RepoName" -ForegroundColor Blue
Write-Host "   Description: URL Shortener - Java Spring Boot Application" -ForegroundColor Blue
Write-Host "   (Leave other settings as default)" -ForegroundColor Blue
Write-Host ""
Write-Host "3. After creating the repository, push the code:" -ForegroundColor Cyan
Write-Host "   git branch -M main" -ForegroundColor Blue
Write-Host "   git push -u origin main" -ForegroundColor Blue
Write-Host ""
Write-Host "4. When prompted, authenticate with GitHub:" -ForegroundColor Cyan
Write-Host "   - Username: Your GitHub username" -ForegroundColor Blue
Write-Host "   - Password: Your GitHub personal access token (or password)" -ForegroundColor Blue
Write-Host ""
Write-Host "========================================" -ForegroundColor Green
