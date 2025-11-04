# GitHub Pages Deployment Script
# Τρέξτε αυτό το script μετά την εγκατάσταση του Git

param(
    [Parameter(Mandatory=$false)]
    [string]$GitHubUsername = "",
    
    [Parameter(Mandatory=$false)]
    [string]$RepoName = "ba-presentation"
)

Write-Host "=== GitHub Pages Deployment ===" -ForegroundColor Cyan
Write-Host ""

# Έλεγχος Git
Write-Host "Checking Git installation..." -ForegroundColor Yellow
try {
    $gitVersion = git --version 2>&1
    Write-Host "✓ Git found: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Git is not installed!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install Git from: https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host "Then restart PowerShell and run this script again." -ForegroundColor Yellow
    exit 1
}

Write-Host ""

# Change to script directory
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

# Έλεγχος αν υπάρχει index.html
if (-not (Test-Path "index.html")) {
    Write-Host "Creating index.html from BA_v1.html..." -ForegroundColor Yellow
    if (Test-Path "BA_v1.html") {
        Copy-Item "BA_v1.html" "index.html"
        Write-Host "✓ index.html created" -ForegroundColor Green
    } else {
        Write-Host "✗ BA_v1.html not found!" -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "✓ index.html exists" -ForegroundColor Green
}

Write-Host ""

# Initialize Git repository (αν δεν υπάρχει)
if (-not (Test-Path ".git")) {
    Write-Host "Initializing Git repository..." -ForegroundColor Yellow
    git init
    Write-Host "✓ Git repository initialized" -ForegroundColor Green
} else {
    Write-Host "✓ Git repository already exists" -ForegroundColor Green
}

Write-Host ""

# Προσθήκη αρχείων
Write-Host "Adding files to Git..." -ForegroundColor Yellow
git add .
Write-Host "✓ Files added" -ForegroundColor Green

Write-Host ""

# Check if there are changes to commit
$status = git status --porcelain
if ($status) {
    Write-Host "Committing changes..." -ForegroundColor Yellow
    git commit -m "Initial commit - BA Presentation"
    Write-Host "✓ Changes committed" -ForegroundColor Green
} else {
    Write-Host "No changes to commit" -ForegroundColor Yellow
}

Write-Host ""

# Check remote
$remoteExists = git remote get-url origin 2>$null
if (-not $remoteExists) {
    if ($GitHubUsername -eq "") {
        Write-Host "=== GitHub Repository Setup Required ===" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "Please provide your GitHub username:" -ForegroundColor Yellow
        $GitHubUsername = Read-Host "GitHub Username"
    }
    
    Write-Host ""
    Write-Host "Repository name (default: ba-presentation):" -ForegroundColor Yellow
    $inputRepoName = Read-Host "Repository Name"
    if ($inputRepoName) {
        $RepoName = $inputRepoName
    }
    
    Write-Host ""
    Write-Host "Adding remote repository..." -ForegroundColor Yellow
    git remote add origin "https://github.com/$GitHubUsername/$RepoName.git"
    Write-Host "✓ Remote added: https://github.com/$GitHubUsername/$RepoName.git" -ForegroundColor Green
    
    Write-Host ""
    Write-Host "⚠ IMPORTANT: Create the repository on GitHub first!" -ForegroundColor Yellow
    Write-Host "  1. Go to: https://github.com/new" -ForegroundColor White
    Write-Host "  2. Repository name: $RepoName" -ForegroundColor White
    Write-Host "  3. Make it PUBLIC" -ForegroundColor White
    Write-Host "  4. DON'T initialize with README" -ForegroundColor White
    Write-Host "  5. Click 'Create repository'" -ForegroundColor White
    Write-Host ""
    Read-Host "Press Enter after creating the repository on GitHub"
} else {
    Write-Host "✓ Remote repository already configured" -ForegroundColor Green
    $remoteUrl = git remote get-url origin
    if ($remoteUrl -match "github.com/([^/]+)/([^/]+)") {
        $GitHubUsername = $matches[1]
        $RepoName = $matches[2] -replace '\.git$', ''
    }
}

Write-Host ""

# Set main branch
Write-Host "Setting main branch..." -ForegroundColor Yellow
git branch -M main 2>$null
Write-Host "✓ Branch set to main" -ForegroundColor Green

Write-Host ""

# Push
Write-Host "=== Ready to Push ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "Run this command to push to GitHub:" -ForegroundColor Yellow
Write-Host "  git push -u origin main" -ForegroundColor White
Write-Host ""
Write-Host "After pushing:" -ForegroundColor Yellow
Write-Host "  1. Go to: https://github.com/$GitHubUsername/$RepoName/settings/pages" -ForegroundColor White
Write-Host "  2. Source: Deploy from a branch" -ForegroundColor White
Write-Host "  3. Branch: main, Folder: / (root)" -ForegroundColor White
Write-Host "  4. Save" -ForegroundColor White
Write-Host ""
Write-Host "Your site will be available at:" -ForegroundColor Green
Write-Host "  https://$GitHubUsername.github.io/$RepoName/" -ForegroundColor Cyan
Write-Host ""

$pushNow = Read-Host "Push now? (y/n)"
if ($pushNow -eq "y" -or $pushNow -eq "Y") {
    Write-Host ""
    Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
    git push -u origin main
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "✓ Successfully pushed to GitHub!" -ForegroundColor Green
        Write-Host ""
        Write-Host "Next: Enable GitHub Pages in repository settings:" -ForegroundColor Yellow
        Write-Host "  https://github.com/$GitHubUsername/$RepoName/settings/pages" -ForegroundColor Cyan
    } else {
        Write-Host ""
        Write-Host "✗ Push failed. Check your credentials and repository URL." -ForegroundColor Red
    }
}

