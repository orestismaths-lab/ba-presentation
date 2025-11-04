# Complete Setup Script - Run this after Git installation
# This script does everything automatically

Write-Host ""
Write-Host "╔══════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║     GitHub Pages - Complete Automated Setup             ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Check Git
Write-Host "[1/6] Checking Git installation..." -ForegroundColor Yellow
try {
    $gitVersion = git --version 2>&1
    Write-Host "    ✓ Git found: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host ""
    Write-Host "    ✗ Git is not installed!" -ForegroundColor Red
    Write-Host ""
    Write-Host "    Please install Git first:" -ForegroundColor Yellow
    Write-Host "    1. Download: https://git-scm.com/download/win" -ForegroundColor White
    Write-Host "    2. Install with default options" -ForegroundColor White
    Write-Host "    3. RESTART PowerShell/VS Code" -ForegroundColor White
    Write-Host "    4. Run this script again" -ForegroundColor White
    Write-Host ""
    Start-Process "https://git-scm.com/download/win"
    exit 1
}

# Navigate to script directory
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath
Write-Host "    ✓ Working directory: $scriptPath" -ForegroundColor Green

Write-Host ""
Write-Host "[2/6] Preparing files..." -ForegroundColor Yellow

# Ensure index.html exists
if (-not (Test-Path "index.html")) {
    if (Test-Path "BA_v1.html") {
        Copy-Item "BA_v1.html" "index.html"
        Write-Host "    ✓ Created index.html" -ForegroundColor Green
    } else {
        Write-Host "    ✗ BA_v1.html not found!" -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "    ✓ index.html exists" -ForegroundColor Green
}

Write-Host ""
Write-Host "[3/6] Initializing Git repository..." -ForegroundColor Yellow

# Initialize Git
if (-not (Test-Path ".git")) {
    git init | Out-Null
    Write-Host "    ✓ Git repository initialized" -ForegroundColor Green
} else {
    Write-Host "    ✓ Git repository already exists" -ForegroundColor Green
}

# Configure Git user (if not set)
$gitUser = git config --global user.name 2>$null
if (-not $gitUser) {
    Write-Host ""
    Write-Host "    Git needs your name and email (one-time setup):" -ForegroundColor Yellow
    $userName = Read-Host "    Enter your name"
    $userEmail = Read-Host "    Enter your email"
    git config --global user.name $userName
    git config --global user.email $userEmail
    Write-Host "    ✓ Git configured" -ForegroundColor Green
}

Write-Host ""
Write-Host "[4/6] Adding files to Git..." -ForegroundColor Yellow
git add . | Out-Null
Write-Host "    ✓ Files added" -ForegroundColor Green

# Check for changes
$status = git status --porcelain
if ($status) {
    Write-Host ""
    Write-Host "[5/6] Committing changes..." -ForegroundColor Yellow
    git commit -m "Initial commit - BA Presentation" | Out-Null
    Write-Host "    ✓ Changes committed" -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "[5/6] No changes to commit" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "[6/6] GitHub Repository Setup..." -ForegroundColor Yellow
Write-Host ""

# Check if remote exists
$remoteExists = git remote get-url origin 2>$null

if (-not $remoteExists) {
    Write-Host "    ⚠ IMPORTANT: Create GitHub repository first!" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "    Steps:" -ForegroundColor White
    Write-Host "    1. Go to: https://github.com/new" -ForegroundColor Cyan
    Write-Host "    2. Repository name: ba-presentation" -ForegroundColor White
    Write-Host "    3. Make it PUBLIC ✓" -ForegroundColor White
    Write-Host "    4. DON'T add README, .gitignore, or license" -ForegroundColor White
    Write-Host "    5. Click 'Create repository'" -ForegroundColor White
    Write-Host ""
    
    $openGitHub = Read-Host "    Open GitHub in browser? (y/n)"
    if ($openGitHub -eq "y" -or $openGitHub -eq "Y") {
        Start-Process "https://github.com/new"
    }
    
    Write-Host ""
    Read-Host "    Press Enter after creating the repository on GitHub"
    
    Write-Host ""
    $githubUsername = Read-Host "    Enter your GitHub username"
    $repoName = Read-Host "    Enter repository name (default: ba-presentation)"
    if (-not $repoName) { $repoName = "ba-presentation" }
    
    Write-Host ""
    Write-Host "    Adding remote repository..." -ForegroundColor Yellow
    git remote add origin "https://github.com/$githubUsername/$repoName.git"
    Write-Host "    ✓ Remote added" -ForegroundColor Green
    
    Write-Host ""
    Write-Host "    Setting main branch..." -ForegroundColor Yellow
    git branch -M main 2>$null
    Write-Host "    ✓ Branch set to main" -ForegroundColor Green
    
    Write-Host ""
    Write-Host "    Pushing to GitHub..." -ForegroundColor Yellow
    Write-Host "    (You may be asked for username/password)" -ForegroundColor Yellow
    Write-Host ""
    
    git push -u origin main
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "    ✓ Successfully pushed to GitHub!" -ForegroundColor Green
    } else {
        Write-Host ""
        Write-Host "    ✗ Push failed. You may need to:" -ForegroundColor Red
        Write-Host "       - Use Personal Access Token instead of password" -ForegroundColor Yellow
        Write-Host "       - Check repository name and username" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "    You can try pushing manually:" -ForegroundColor Yellow
        Write-Host "    git push -u origin main" -ForegroundColor White
    }
} else {
    Write-Host "    ✓ Remote repository already configured" -ForegroundColor Green
    $remoteUrl = git remote get-url origin
    if ($remoteUrl -match "github.com/([^/]+)/([^/]+)") {
        $githubUsername = $matches[1]
        $repoName = $matches[2] -replace '\.git$', ''
    }
}

Write-Host ""
Write-Host "╔══════════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║                    Almost Done!                         ║" -ForegroundColor Green
Write-Host "╚══════════════════════════════════════════════════════════╝" -ForegroundColor Green
Write-Host ""

if ($githubUsername -and $repoName) {
    Write-Host "Next step: Enable GitHub Pages" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "1. Go to: https://github.com/$githubUsername/$repoName/settings/pages" -ForegroundColor Cyan
    Write-Host "2. Source: Deploy from a branch" -ForegroundColor White
    Write-Host "3. Branch: main, Folder: / (root)" -ForegroundColor White
    Write-Host "4. Click Save" -ForegroundColor White
    Write-Host ""
    Write-Host "Your site will be available at:" -ForegroundColor Green
    Write-Host "  https://$githubUsername.github.io/$repoName/" -ForegroundColor Cyan
    Write-Host ""
    
    $openPages = Read-Host "Open GitHub Pages settings? (y/n)"
    if ($openPages -eq "y" -or $openPages -eq "Y") {
        Start-Process "https://github.com/$githubUsername/$repoName/settings/pages"
    }
} else {
    Write-Host "To enable GitHub Pages:" -ForegroundColor Yellow
    Write-Host "1. Go to your repository Settings → Pages" -ForegroundColor White
    Write-Host "2. Source: Deploy from a branch → main → / (root)" -ForegroundColor White
    Write-Host "3. Save" -ForegroundColor White
}

Write-Host ""
Write-Host "Setup complete! 🎉" -ForegroundColor Green
Write-Host ""

