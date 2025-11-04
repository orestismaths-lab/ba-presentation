# Quick Push to GitHub Script
# Run this after creating the GitHub repository

param(
    [Parameter(Mandatory=$true)]
    [string]$GitHubUsername,
    
    [Parameter(Mandatory=$false)]
    [string]$RepoName = "ba-presentation"
)

$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

Write-Host ""
Write-Host "=== Pushing to GitHub ===" -ForegroundColor Cyan
Write-Host ""

# Navigate to script directory
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

# Check if remote exists
$remoteExists = git remote get-url origin 2>$null

if (-not $remoteExists) {
    Write-Host "Adding remote repository..." -ForegroundColor Yellow
    git remote add origin "https://github.com/$GitHubUsername/$RepoName.git"
    Write-Host "✓ Remote added: https://github.com/$GitHubUsername/$RepoName.git" -ForegroundColor Green
} else {
    Write-Host "Remote already exists, updating..." -ForegroundColor Yellow
    git remote set-url origin "https://github.com/$GitHubUsername/$RepoName.git"
    Write-Host "✓ Remote updated" -ForegroundColor Green
}

Write-Host ""
Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
Write-Host "(You may be asked for username/password or token)" -ForegroundColor Yellow
Write-Host ""

git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✓ Successfully pushed to GitHub!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Next: Enable GitHub Pages" -ForegroundColor Yellow
    Write-Host "1. Go to: https://github.com/$GitHubUsername/$RepoName/settings/pages" -ForegroundColor Cyan
    Write-Host "2. Source: Deploy from a branch" -ForegroundColor White
    Write-Host "3. Branch: main, Folder: / (root)" -ForegroundColor White
    Write-Host "4. Save" -ForegroundColor White
    Write-Host ""
    Write-Host "Your site will be at: https://$GitHubUsername.github.io/$RepoName/" -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "✗ Push failed. Common issues:" -ForegroundColor Red
    Write-Host "  - Repository doesn't exist on GitHub (create it first)" -ForegroundColor Yellow
    Write-Host "  - Need Personal Access Token (use token instead of password)" -ForegroundColor Yellow
    Write-Host "  - Wrong username or repository name" -ForegroundColor Yellow
}

