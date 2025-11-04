# Simple deployment helper
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

Write-Host ""
Write-Host "=== GitHub Deployment Helper ===" -ForegroundColor Cyan
Write-Host ""

$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

# Check status
$branch = git branch --show-current 2>$null
$commitCount = (git log --oneline 2>$null | Measure-Object -Line).Lines
$remoteUrl = git remote get-url origin 2>$null

Write-Host "Current Status:" -ForegroundColor Yellow
Write-Host "  Branch: $branch" -ForegroundColor Gray
Write-Host "  Commits: $commitCount" -ForegroundColor Gray

if ($remoteUrl) {
    Write-Host "  Remote: $remoteUrl" -ForegroundColor Green
    Write-Host ""
    Write-Host "Remote is configured. You can push with:" -ForegroundColor Yellow
    Write-Host "  git push -u origin main" -ForegroundColor White
    Write-Host ""
    
    if ($remoteUrl -match "github.com/([^/]+)/([^/]+)") {
        $githubUsername = $matches[1]
        $repoName = $matches[2] -replace '\.git$', ''
        Write-Host "GitHub Pages settings:" -ForegroundColor Yellow
        Write-Host "  https://github.com/$githubUsername/$repoName/settings/pages" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "Site URL:" -ForegroundColor Yellow
        Write-Host "  https://$githubUsername.github.io/$repoName/" -ForegroundColor Cyan
    }
} else {
    Write-Host "  Remote: Not configured" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "To set up GitHub:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "1. Create repository: https://github.com/new" -ForegroundColor Cyan
    Write-Host "   - Name: ba-presentation" -ForegroundColor White
    Write-Host "   - Public" -ForegroundColor White
    Write-Host "   - Don't initialize with README" -ForegroundColor White
    Write-Host ""
    Write-Host "2. Run these commands:" -ForegroundColor Yellow
    Write-Host "   git remote add origin https://github.com/YOUR_USERNAME/ba-presentation.git" -ForegroundColor White
    Write-Host "   git push -u origin main" -ForegroundColor White
    Write-Host ""
    Write-Host "3. Enable GitHub Pages:" -ForegroundColor Yellow
    Write-Host "   Go to: https://github.com/YOUR_USERNAME/ba-presentation/settings/pages" -ForegroundColor Cyan
    Write-Host "   Source: Deploy from branch → main → / (root)" -ForegroundColor White
}

Write-Host ""

