# Fix Push Issues - Troubleshooting Script
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

Write-Host ""
Write-Host "=== Troubleshooting Push Issues ===" -ForegroundColor Cyan
Write-Host ""

$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

# Check if remote exists
$remoteUrl = git remote get-url origin 2>$null

if (-not $remoteUrl) {
    Write-Host "[Problem Found] No remote repository configured" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Let's set it up:" -ForegroundColor White
    Write-Host ""
    
    # Ask for GitHub details
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
    Write-Host "Step 1: GitHub Repository Info" -ForegroundColor Cyan
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
    Write-Host ""
    
    Write-Host "Have you created the repository on GitHub?" -ForegroundColor Yellow
    Write-Host "  If NO, go to: https://github.com/new" -ForegroundColor Cyan
    Write-Host "  - Name: ba-presentation" -ForegroundColor White
    Write-Host "  - Public" -ForegroundColor White
    Write-Host "  - Don't initialize with README" -ForegroundColor White
    Write-Host ""
    
    $repoCreated = Read-Host "  Repository created? (y/n)"
    
    if ($repoCreated -eq "y" -or $repoCreated -eq "Y") {
        Write-Host ""
        $githubUsername = Read-Host "  Enter your GitHub username"
        $repoName = Read-Host "  Enter repository name (default: ba-presentation)"
        if (-not $repoName) { $repoName = "ba-presentation" }
        
        Write-Host ""
        Write-Host "Adding remote..." -ForegroundColor Yellow
        git remote add origin "https://github.com/$githubUsername/$repoName.git" 2>&1 | Out-Null
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✓ Remote added successfully" -ForegroundColor Green
            $remoteUrl = "https://github.com/$githubUsername/$repoName.git"
        } else {
            # Try updating if exists
            git remote set-url origin "https://github.com/$githubUsername/$repoName.git" 2>&1 | Out-Null
            Write-Host "✓ Remote updated" -ForegroundColor Green
            $remoteUrl = "https://github.com/$githubUsername/$repoName.git"
        }
        
        Write-Host ""
        Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
        Write-Host "Step 2: Testing Connection" -ForegroundColor Cyan
        Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
        Write-Host ""
        
        Write-Host "Testing if repository exists..." -ForegroundColor Yellow
        $testResult = git ls-remote origin 2>&1
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✓ Repository exists and is accessible" -ForegroundColor Green
            Write-Host ""
            Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
            Write-Host "Step 3: Push to GitHub" -ForegroundColor Cyan
            Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
            Write-Host ""
            Write-Host "Ready to push! This will ask for authentication." -ForegroundColor Yellow
            Write-Host ""
            Write-Host "IMPORTANT: If asked for password, use Personal Access Token:" -ForegroundColor Yellow
            Write-Host "  1. Create token: https://github.com/settings/tokens" -ForegroundColor Cyan
            Write-Host "  2. Generate new token (classic)" -ForegroundColor White
            Write-Host "  3. Select scope: repo" -ForegroundColor White
            Write-Host "  4. Copy token and use it as password" -ForegroundColor White
            Write-Host ""
            
            $pushNow = Read-Host "  Push now? (y/n)"
            if ($pushNow -eq "y" -or $pushNow -eq "Y") {
                Write-Host ""
                Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
                Write-Host ""
                
                git push -u origin main 2>&1 | ForEach-Object {
                    if ($_ -match "error|fatal|denied|authentication|unauthorized") {
                        Write-Host "  $_" -ForegroundColor Red
                    } elseif ($_ -match "Username|Password|token") {
                        Write-Host "  $_" -ForegroundColor Yellow
                    } else {
                        Write-Host "  $_" -ForegroundColor Gray
                    }
                }
                
                if ($LASTEXITCODE -eq 0) {
                    Write-Host ""
                    Write-Host "╔══════════════════════════════════════════════════════════╗" -ForegroundColor Green
                    Write-Host "║              ✓ Successfully Pushed!                     ║" -ForegroundColor Green
                    Write-Host "╚══════════════════════════════════════════════════════════╝" -ForegroundColor Green
                    Write-Host ""
                    Write-Host "Next: Enable GitHub Pages" -ForegroundColor Yellow
                    Write-Host "  https://github.com/$githubUsername/$repoName/settings/pages" -ForegroundColor Cyan
                    Write-Host ""
                    Write-Host "Your site will be at:" -ForegroundColor Green
                    Write-Host "  https://$githubUsername.github.io/$repoName/" -ForegroundColor Cyan
                } else {
                    Write-Host ""
                    Write-Host "╔══════════════════════════════════════════════════════════╗" -ForegroundColor Red
                    Write-Host "║           ✗ Push Failed                                ║" -ForegroundColor Red
                    Write-Host "╚══════════════════════════════════════════════════════════╝" -ForegroundColor Red
                    Write-Host ""
                    Write-Host "Common solutions:" -ForegroundColor Yellow
                    Write-Host ""
                    Write-Host "1. Authentication Failed:" -ForegroundColor White
                    Write-Host "   → Use Personal Access Token (not password)" -ForegroundColor Cyan
                    Write-Host "   → Create token: https://github.com/settings/tokens" -ForegroundColor Cyan
                    Write-Host "   → Scope: repo (full control)" -ForegroundColor White
                    Write-Host ""
                    Write-Host "2. Repository doesn't exist:" -ForegroundColor White
                    Write-Host "   → Check: https://github.com/$githubUsername/$repoName" -ForegroundColor Cyan
                    Write-Host "   → Make sure it's PUBLIC" -ForegroundColor White
                    Write-Host ""
                    Write-Host "3. Wrong URL:" -ForegroundColor White
                    Write-Host "   → Check username and repository name" -ForegroundColor White
                    Write-Host "   → Current: $remoteUrl" -ForegroundColor Gray
                    Write-Host ""
                    Write-Host "Try again manually:" -ForegroundColor Yellow
                    Write-Host "  git push -u origin main" -ForegroundColor White
                }
            }
        } else {
            Write-Host ""
            Write-Host "✗ Cannot access repository" -ForegroundColor Red
            Write-Host ""
            Write-Host "Possible issues:" -ForegroundColor Yellow
            Write-Host "  • Repository doesn't exist: https://github.com/$githubUsername/$repoName" -ForegroundColor White
            Write-Host "  • Repository is private (needs to be PUBLIC for GitHub Pages)" -ForegroundColor White
            Write-Host "  • Wrong username or repository name" -ForegroundColor White
            Write-Host ""
            Write-Host "Check the repository URL and try again." -ForegroundColor Yellow
        }
    } else {
        Write-Host ""
        Write-Host "Please create the repository first:" -ForegroundColor Yellow
        Write-Host "  https://github.com/new" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "Then run this script again." -ForegroundColor White
    }
} else {
    Write-Host "[Status] Remote is configured: $remoteUrl" -ForegroundColor Green
    Write-Host ""
    
    if ($remoteUrl -match "github.com/([^/]+)/([^/]+)") {
        $githubUsername = $matches[1]
        $repoName = $matches[2] -replace '\.git$', ''
        
        Write-Host "Testing connection..." -ForegroundColor Yellow
        $testResult = git ls-remote origin 2>&1
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✓ Repository is accessible" -ForegroundColor Green
            Write-Host ""
            Write-Host "Trying to push..." -ForegroundColor Yellow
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
                Write-Host "✓ Successfully pushed!" -ForegroundColor Green
            } else {
                Write-Host ""
                Write-Host "✗ Push failed. Check authentication." -ForegroundColor Red
                Write-Host "  Use Personal Access Token: https://github.com/settings/tokens" -ForegroundColor Cyan
            }
        } else {
            Write-Host "✗ Cannot access repository" -ForegroundColor Red
            Write-Host "  Check: https://github.com/$githubUsername/$repoName" -ForegroundColor Cyan
        }
    }
}

Write-Host ""

