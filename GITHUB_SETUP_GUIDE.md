# GitHub Setup Guide for URL Shortener Project

This guide will help you push your URL Shortener project to GitHub.

## 🚀 Quick Start (Easiest Method)

### Option 1: Run the Automated Script (Recommended)

**Double-click the file:** `push-to-github.bat` (Windows Batch) or run `push-to-github.ps1` (PowerShell)

That's it! The script will:
- ✅ Initialize Git repository
- ✅ Add all files
- ✅ Create initial commit
- ✅ Add GitHub remote
- ✅ Push to GitHub
- ✅ Handle authentication prompts

### Option 2: Manual Setup

If the automated script doesn't work, follow these steps:

## Prerequisites

Before starting, ensure you have:
- ✓ Git installed on your computer ([Download Git](https://git-scm.com/download/win))
- ✓ GitHub account created ([Create account](https://github.com/signup))
- ✓ GitHub Personal Access Token or password ready for authentication

## Step 1: Install Git (If Not Already Installed)

1. Download Git from: https://git-scm.com/download/win
2. Run the installer with default settings
3. Restart your terminal/PowerShell after installation

## Step 2: Create Repository on GitHub

1. Go to https://github.com/new
2. Fill in the following details:
   - **Repository name**: `PROJECT-URL-SHORTENER`
   - **Description**: `URL Shortener - Java Spring Boot Application with H2 Database`
   - **Visibility**: Choose "Public" or "Private" based on preference
   - **Initialize repository**: Leave unchecked (we'll push existing files)
3. Click "Create repository"
4. Copy the repository URL (looks like: `https://github.com/bilasroy2002-cloud/PROJECT-URL-SHORTENER.git`)

## Step 3: Initialize Git & Push Code

Open PowerShell or Command Prompt and run:

```bash
# Navigate to project directory
cd "c:\Users\bilas\Downloads\New folder"

# Initialize git repository
git init

# Add all files
git add .

# Configure Git user (if not already configured globally)
git config user.name "Your Name"
git config user.email "your.email@example.com"

# Create initial commit
git commit -m "Initial commit: URL Shortener - Java Spring Boot Application"

# Add remote repository (replace URL with your actual repository URL)
git remote add origin https://github.com/bilasroy2002-cloud/PROJECT-URL-SHORTENER.git

# Rename branch to main (GitHub default)
git branch -M main

# Push code to GitHub
git push -u origin main
```

## Step 4: Authentication

When you run `git push`, you'll be prompted for authentication:

### Option A: Using Personal Access Token (Recommended)
1. Go to GitHub Settings → Developer settings → Personal access tokens
2. Click "Generate new token"
3. Select scopes: `repo` (full control of private repositories)
4. Click "Generate token"
5. Copy the token (you won't see it again!)
6. When Git asks for password, paste the token

### Option B: Using GitHub Credentials
1. Enter your GitHub username
2. Enter your GitHub password
3. Note: Password authentication is being phased out, use Personal Access Token instead

## Verification

After pushing, verify your code is on GitHub:

1. Go to: https://github.com/bilasroy2002-cloud/PROJECT-URL-SHORTENER
2. You should see all your project files
3. You can clone it anywhere with: `git clone https://github.com/bilasroy2002-cloud/PROJECT-URL-SHORTENER.git`

## Useful Git Commands

```bash
# Check status
git status

# View commit history
git log

# Push updates to GitHub (after making changes)
git add .
git commit -m "Your commit message"
git push

# Clone repository to another location
git clone https://github.com/bilasroy2002-cloud/PROJECT-URL-SHORTENER.git

# Add SSH key (optional but more secure)
# Follow GitHub docs: https://docs.github.com/en/authentication/connecting-to-github-with-ssh
```

## Automated Setup (PowerShell)

Alternatively, you can save this script and run it:

```powershell
# Save as: setup-github.ps1
param(
    [string]$GitHubUsername = "bilasroy2002-cloud",
    [string]$RepoName = "PROJECT-URL-SHORTENER"
)

# Initialize repository
git init
git add .
git commit -m "Initial commit: URL Shortener Project"

# Configure user
git config user.name "Your Name"
git config user.email "your.email@example.com"

# Add remote and push
$remoteUrl = "https://github.com/$GitHubUsername/$RepoName.git"
git remote add origin $remoteUrl
git branch -M main
git push -u origin main

Write-Host "✓ Code pushed to GitHub!"
Write-Host "Repository: $remoteUrl"
```

Then run:
```bash
powershell -ExecutionPolicy Bypass -File setup-github.ps1
```

## Troubleshooting

### Git command not found
- Make sure Git is installed and in your PATH
- Restart PowerShell/Command Prompt after installing Git

### Authentication failed
- Check that your Personal Access Token or password is correct
- If using 2FA, you must use a Personal Access Token

### Repository already exists
- Delete the `.git` folder and start over: `rm -r .git` (PowerShell) or `rmdir /s .git` (CMD)

### Large files warning
- The JAR file in `target/` is large but necessary
- If you want to exclude it, add to `.gitignore`: `target/`

## Additional Resources

- [GitHub Documentation](https://docs.github.com)
- [Git Documentation](https://git-scm.com/doc)
- [GitHub CLI](https://cli.github.com/) - Alternative command-line tool

---

**Your project is ready to share!** Once on GitHub, you can:
- Share the repository link with others
- Collaborate with team members
- Use GitHub Issues and Pull Requests
- Enable GitHub Actions for CI/CD
- Host documentation in GitHub Pages

Enjoy your URL Shortener project on GitHub! 🎉
