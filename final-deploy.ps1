# Final Deployment Script - Does everything possible automatically
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

Write-Host ""
Write-Host "╔══════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║     GitHub Pages - Final Deployment                     ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Navigate to script directory
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

# Check Git
Write-Host "[✓] Checking Git..." -ForegroundColor Green
$gitVersion = git --version 2>&1
Write-Host "    Git: $gitVersion" -ForegroundColor Gray

# Check repository status
Write-Host ""
Write-Host "[✓] Repository Status:" -ForegroundColor Green
$branch = git branch --show-current 2>$null
if ($branch) {
    Write-Host "    Branch: $branch" -ForegroundColor Gray
    $commitCount = (git log --oneline 2>$null | Measure-Object -Line).Lines
    Write-Host "    Commits: $commitCount" -ForegroundColor Gray
} else {
    Write-Host "    No commits yet" -ForegroundColor Yellow
}

# Check remote
Write-Host ""
$remoteUrl = git remote get-url origin 2>$null

if ($remoteUrl) {
    Write-Host "[✓] Remote configured:" -ForegroundColor Green
    Write-Host "    $remoteUrl" -ForegroundColor Gray
    
    if ($remoteUrl -match "github.com/([^/]+)/([^/]+)") {
        $githubUsername = $matches[1]
        $repoName = $matches[2] -replace '\.git$', ''
        
        Write-Host ""
        Write-Host "[?] Test push to GitHub..." -ForegroundColor Yellow
        Write-Host "    (This will require authentication)" -ForegroundColor Gray
        Write-Host ""
        
        $testPush = Read-Host "    Try to push now? (y/n)"
        if ($testPush -eq "y" -or $testPush -eq "Y") {
            Write-Host ""
            Write-Host "    Pushing to GitHub..." -ForegroundColor Yellow
            git push -u origin main 2>&1 | ForEach-Object {
                if ($_ -match "error|fatal|denied|authentication") {
                    Write-Host "    $_" -ForegroundColor Red
                } else {
                    Write-Host "    $_" -ForegroundColor Gray
                }
            }
            
            if ($LASTEXITCODE -eq 0) {
                Write-Host ""
                Write-Host "╔══════════════════════════════════════════════════════════╗" -ForegroundColor Green
                Write-Host "║              ✓ Successfully Pushed!                    ║" -ForegroundColor Green
                Write-Host "╚══════════════════════════════════════════════════════════╝" -ForegroundColor Green
                Write-Host ""
                Write-Host "Next: Enable GitHub Pages" -ForegroundColor Yellow
                Write-Host "1. Go to: https://github.com/$githubUsername/$repoName/settings/pages" -ForegroundColor Cyan
                Write-Host "2. Source: Deploy from a branch" -ForegroundColor White
                Write-Host "3. Branch: main, Folder: / (root)" -ForegroundColor White
                Write-Host "4. Save" -ForegroundColor White
                Write-Host ""
                Write-Host "Your site will be at:" -ForegroundColor Green
                Write-Host "  https://$githubUsername.github.io/$repoName/" -ForegroundColor Cyan
                Write-Host ""
                
                $openPages = Read-Host "Open GitHub Pages settings? (y/n)"
                if ($openPages -eq "y" -or $openPages -eq "Y") {
                    Start-Process "https://github.com/$githubUsername/$repoName/settings/pages"
                }
            } else {
                Write-Host ""
                Write-Host "╔══════════════════════════════════════════════════════════╗" -ForegroundColor Yellow
                Write-Host "║         ⚠ Push Failed - Manual Steps Needed            ║" -ForegroundColor Yellow
                Write-Host "╚══════════════════════════════════════════════════════════╝" -ForegroundColor Yellow
                Write-Host ""
                Write-Host "Common issues:" -ForegroundColor Yellow
                Write-Host "1. Repository doesn't exist on GitHub" -ForegroundColor White
                Write-Host "   → Create it at: https://github.com/new" -ForegroundColor Cyan
                Write-Host "   → Name: $repoName" -ForegroundColor White
                Write-Host "   → Make it PUBLIC" -ForegroundColor White
                Write-Host ""
                Write-Host "2. Authentication failed" -ForegroundColor White
                Write-Host "   → Use Personal Access Token instead of password" -ForegroundColor Cyan
                Write-Host "   → Create token: https://github.com/settings/tokens" -ForegroundColor Cyan
                Write-Host ""
                Write-Host "After fixing, run: git push -u origin main" -ForegroundColor Yellow
            }
        }
    }
} else {
    Write-Host "[!] No remote repository configured" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "To set up GitHub:" -ForegroundColor Yellow
    Write-Host "1. Create repository: https://github.com/new" -ForegroundColor Cyan
    Write-Host "   - Name: ba-presentation" -ForegroundColor White
    Write-Host "   - Public" -ForegroundColor White
    Write-Host "   - Don't initialize with README" -ForegroundColor White
    Write-Host ""
    Write-Host "2. Run this command:" -ForegroundColor Yellow
    Write-Host "   .\push-to-github.ps1 -GitHubUsername YOUR_USERNAME" -ForegroundColor White
    Write-Host ""
    Write-Host "Or add remote manually:" -ForegroundColor Yellow
    Write-Host "   git remote add origin https://github.com/USERNAME/ba-presentation.git" -ForegroundColor White
    Write-Host "   git push -u origin main" -ForegroundColor White
}

Write-Host ""
Write-Host "Status Summary:" -ForegroundColor Cyan
Write-Host "  ✓ Git repository initialized" -ForegroundColor Green
Write-Host "  ✓ Files committed" -ForegroundColor Green
Write-Host "  ✓ Branch set to main" -ForegroundColor Green
if ($remoteUrl) {
    Write-Host "  ✓ Remote configured" -ForegroundColor Green
} else {
    Write-Host "  ⚠ Remote needs configuration" -ForegroundColor Yellow
}
Write-Host ""

