# Complete Setup - Helps you finish the GitHub deployment
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

Write-Host ""
Write-Host "╔══════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║     GitHub Pages - Complete Setup Helper                ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Navigate to script directory
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

# Check current status
Write-Host "[Status Check]" -ForegroundColor Yellow
Write-Host ""

# Git status
$branch = git branch --show-current 2>$null
$commitCount = (git log --oneline 2>$null | Measure-Object -Line).Lines
$remoteUrl = git remote get-url origin 2>$null

Write-Host "  Git Repository: ✓ Initialized" -ForegroundColor Green
Write-Host "  Branch: $branch" -ForegroundColor Gray
Write-Host "  Commits: $commitCount" -ForegroundColor Gray

if ($remoteUrl) {
    Write-Host "  Remote: ✓ Configured" -ForegroundColor Green
    Write-Host "    $remoteUrl" -ForegroundColor Gray
} else {
    Write-Host "  Remote: ✗ Not configured" -ForegroundColor Yellow
}

Write-Host ""

# Check if files are ready
if (Test-Path "index.html") {
    Write-Host "  Presentation: ✓ Ready (index.html)" -ForegroundColor Green
} else {
    Write-Host "  Presentation: ✗ Missing index.html" -ForegroundColor Red
}

Write-Host ""

# Next steps
if (-not $remoteUrl) {
    Write-Host "[Next Steps]" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "You need to:" -ForegroundColor White
    Write-Host "  1. Create GitHub repository" -ForegroundColor Cyan
    Write-Host "  2. Add remote and push" -ForegroundColor Cyan
    Write-Host "  3. Enable GitHub Pages" -ForegroundColor Cyan
    Write-Host ""
    
    Write-Host "Let's do it step by step:" -ForegroundColor Yellow
    Write-Host ""
    
    # Step 1: Create repository
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
    Write-Host "STEP 1: Create GitHub Repository" -ForegroundColor Cyan
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  I'll open GitHub for you..." -ForegroundColor White
    Write-Host ""
    
    $createRepo = Read-Host "  Open GitHub to create repository? (y/n)"
    if ($createRepo -eq "y" -or $createRepo -eq "Y") {
        Start-Process "https://github.com/new"
        Write-Host ""
        Write-Host "  Instructions:" -ForegroundColor Yellow
        Write-Host "  • Repository name: ba-presentation" -ForegroundColor White
        Write-Host "  • Description: Business Analysts Chapter Presentation" -ForegroundColor White
        Write-Host "  • Public ✓ (must be public for GitHub Pages)" -ForegroundColor White
        Write-Host "  • DON'T check README, .gitignore, or license" -ForegroundColor White
        Write-Host "  • Click 'Create repository'" -ForegroundColor White
        Write-Host ""
        Read-Host "  Press Enter after creating the repository"
    }
    
    Write-Host ""
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
    Write-Host "STEP 2: Configure Remote and Push" -ForegroundColor Cyan
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
    Write-Host ""
    
    $githubUsername = Read-Host "  Enter your GitHub username"
    $repoName = Read-Host "  Enter repository name (default: ba-presentation)"
    if (-not $repoName) { $repoName = "ba-presentation" }
    
    Write-Host ""
    Write-Host "  Adding remote repository..." -ForegroundColor Yellow
    git remote add origin "https://github.com/$githubUsername/$repoName.git" 2>&1 | Out-Null
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  ✓ Remote added" -ForegroundColor Green
    } else {
        # Try to update if exists
        git remote set-url origin "https://github.com/$githubUsername/$repoName.git" 2>&1 | Out-Null
        Write-Host "  ✓ Remote updated" -ForegroundColor Green
    }
    
    Write-Host ""
    Write-Host "  Pushing to GitHub..." -ForegroundColor Yellow
    Write-Host "  (You may be asked for username/password)" -ForegroundColor Gray
    Write-Host ""
    
    git push -u origin main 2>&1 | ForEach-Object {
        Write-Host "  $_" -ForegroundColor Gray
    }
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "  ✓ Successfully pushed!" -ForegroundColor Green
        $pushSuccess = $true
    } else {
        Write-Host ""
        Write-Host "  ⚠ Push failed. Possible reasons:" -ForegroundColor Yellow
        Write-Host "    • Repository doesn't exist (create it first)" -ForegroundColor White
        Write-Host "    • Need Personal Access Token (not password)" -ForegroundColor White
        Write-Host "    • Wrong username/repository name" -ForegroundColor White
        Write-Host ""
        Write-Host "  You can try manually:" -ForegroundColor Yellow
        Write-Host "    git push -u origin main" -ForegroundColor White
        $pushSuccess = $false
    }
    
    if ($pushSuccess) {
        Write-Host ""
        Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
        Write-Host "STEP 3: Enable GitHub Pages" -ForegroundColor Cyan
        Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
        Write-Host ""
        Write-Host "  Almost done! Just need to enable GitHub Pages:" -ForegroundColor White
        Write-Host ""
        Write-Host "  1. Go to: https://github.com/$githubUsername/$repoName/settings/pages" -ForegroundColor Cyan
        Write-Host "  2. Source: Deploy from a branch" -ForegroundColor White
        Write-Host "  3. Branch: main" -ForegroundColor White
        Write-Host "  4. Folder: / (root)" -ForegroundColor White
        Write-Host "  5. Click Save" -ForegroundColor White
        Write-Host ""
        Write-Host "  Your site will be at:" -ForegroundColor Green
        Write-Host "    https://$githubUsername.github.io/$repoName/" -ForegroundColor Cyan
        Write-Host ""
        
        $openPages = Read-Host "  Open GitHub Pages settings? (y/n)"
        if ($openPages -eq "y" -or $openPages -eq "Y") {
            Start-Process "https://github.com/$githubUsername/$repoName/settings/pages"
        }
        
        Write-Host ""
        Write-Host "╔══════════════════════════════════════════════════════════╗" -ForegroundColor Green
        Write-Host "║           🎉 Setup Complete!                            ║" -ForegroundColor Green
        Write-Host "╚══════════════════════════════════════════════════════════╝" -ForegroundColor Green
        Write-Host ""
        Write-Host "  After enabling GitHub Pages, wait 1-2 minutes" -ForegroundColor Yellow
        Write-Host "  Then visit: https://$githubUsername.github.io/$repoName/" -ForegroundColor Cyan
    }
} else {
    # Remote exists, check if we can push
    Write-Host "[Remote Already Configured]" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "  Remote: $remoteUrl" -ForegroundColor Gray
    Write-Host ""
    
    if ($remoteUrl -match "github.com/([^/]+)/([^/]+)") {
        $githubUsername = $matches[1]
        $repoName = $matches[2] -replace '\.git$', ''
        
        Write-Host "  Testing connection..." -ForegroundColor Yellow
        $testFetch = git fetch origin 2>&1
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  ✓ Connected to GitHub" -ForegroundColor Green
            Write-Host ""
            Write-Host "  Current branch: $branch" -ForegroundColor Gray
            Write-Host ""
            
            $pushNow = Read-Host "  Push changes to GitHub? (y/n)"
            if ($pushNow -eq "y" -or $pushNow -eq "Y") {
                Write-Host ""
                Write-Host "  Pushing..." -ForegroundColor Yellow
                git push -u origin main 2>&1 | ForEach-Object {
                    Write-Host "  $_" -ForegroundColor Gray
                }
                
                if ($LASTEXITCODE -eq 0) {
                    Write-Host ""
                    Write-Host "  ✓ Successfully pushed!" -ForegroundColor Green
                    Write-Host ""
                    Write-Host "  Check GitHub Pages:" -ForegroundColor Yellow
                    Write-Host "    https://github.com/$githubUsername/$repoName/settings/pages" -ForegroundColor Cyan
                    Write-Host ""
                    Write-Host "  Site URL:" -ForegroundColor Yellow
                    Write-Host "    https://$githubUsername.github.io/$repoName/" -ForegroundColor Cyan
                }
            }
        } else {
            Write-Host "  ⚠ Cannot connect. Repository may not exist yet." -ForegroundColor Yellow
            Write-Host ""
            Write-Host "  Make sure the repository exists at:" -ForegroundColor White
            Write-Host "    https://github.com/$githubUsername/$repoName" -ForegroundColor Cyan
        }
    }
}

Write-Host ""

