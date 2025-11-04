# Fix Remote and Push
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

Write-Host ""
Write-Host "=== Fix Remote and Push ===" -ForegroundColor Cyan
Write-Host ""

$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

# Current remote
$currentRemote = git remote get-url origin 2>$null
Write-Host "Current remote: $currentRemote" -ForegroundColor Gray
Write-Host ""

# Set correct remote
Write-Host "Setting correct remote URL..." -ForegroundColor Yellow
git remote remove origin 2>&1 | Out-Null
git remote add origin https://github.com/orestismaths-lab/ba-presentation.git 2>&1 | Out-Null

if ($LASTEXITCODE -ne 0) {
    git remote set-url origin https://github.com/orestismaths-lab/ba-presentation.git 2>&1 | Out-Null
}

Write-Host "Remote set to: https://github.com/orestismaths-lab/ba-presentation.git" -ForegroundColor Green
Write-Host ""

# Check if repository exists
Write-Host "Checking if repository exists..." -ForegroundColor Yellow
$testResult = git ls-remote origin 2>&1

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "Repository not found or not accessible!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please create the repository first:" -ForegroundColor Yellow
    Write-Host "  1. Go to: https://github.com/new" -ForegroundColor Cyan
    Write-Host "  2. Repository name: ba-presentation" -ForegroundColor White
    Write-Host "  3. Description: Business Analysts Chapter Presentation" -ForegroundColor White
    Write-Host "  4. Public (must be public for GitHub Pages)" -ForegroundColor White
    Write-Host "  5. DON'T check README, .gitignore, or license" -ForegroundColor White
    Write-Host "  6. Click 'Create repository'" -ForegroundColor White
    Write-Host ""
    
    $openGitHub = Read-Host "Open GitHub to create repository? (y/n)"
    if ($openGitHub -eq "y" -or $openGitHub -eq "Y") {
        Start-Process "https://github.com/new"
    }
    
    Write-Host ""
    Read-Host "Press Enter after creating the repository"
    
    Write-Host ""
    Write-Host "Testing again..." -ForegroundColor Yellow
    $testResult = git ls-remote origin 2>&1
}

if ($LASTEXITCODE -eq 0) {
    Write-Host "Repository exists! Proceeding with push..." -ForegroundColor Green
    Write-Host ""
    Write-Host "NOTE: If asked for password, use Personal Access Token:" -ForegroundColor Yellow
    Write-Host "  Create token: https://github.com/settings/tokens" -ForegroundColor Cyan
    Write-Host "  Scope: repo" -ForegroundColor White
    Write-Host ""
    
    git push -u origin main 2>&1 | ForEach-Object {
        if ($_ -match "error|fatal|denied|authentication|unauthorized") {
            Write-Host "  $_" -ForegroundColor Red
        } else {
            Write-Host "  $_" -ForegroundColor Gray
        }
    }
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "SUCCESS! Push completed!" -ForegroundColor Green
        Write-Host ""
        Write-Host "Next: Enable GitHub Pages" -ForegroundColor Yellow
        Write-Host "  https://github.com/orestismaths-lab/ba-presentation/settings/pages" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "Your site will be at:" -ForegroundColor Green
        Write-Host "  https://orestismaths-lab.github.io/ba-presentation/" -ForegroundColor Cyan
        Write-Host ""
        
        $openPages = Read-Host "Open GitHub Pages settings? (y/n)"
        if ($openPages -eq "y" -or $openPages -eq "Y") {
            Start-Process "https://github.com/orestismaths-lab/ba-presentation/settings/pages"
        }
    } else {
        Write-Host ""
        Write-Host "Push failed. Check authentication." -ForegroundColor Red
        Write-Host "Use Personal Access Token: https://github.com/settings/tokens" -ForegroundColor Cyan
    }
} else {
    Write-Host ""
    Write-Host "Still cannot access repository." -ForegroundColor Red
    Write-Host "Make sure:" -ForegroundColor Yellow
    Write-Host "  - Repository exists: https://github.com/orestismaths-lab/ba-presentation" -ForegroundColor White
    Write-Host "  - Repository is PUBLIC" -ForegroundColor White
    Write-Host "  - You have access to it" -ForegroundColor White
}

Write-Host ""

