# Simple Push Helper - No complex syntax
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

Write-Host ""
Write-Host "=== Simple Push Helper ===" -ForegroundColor Cyan
Write-Host ""

$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

# Check remote
$remoteUrl = git remote get-url origin 2>$null

if (-not $remoteUrl) {
    Write-Host "No remote configured. Let's set it up:" -ForegroundColor Yellow
    Write-Host ""
    
    Write-Host "Have you created the repository on GitHub?" -ForegroundColor White
    Write-Host "  If not, go to: https://github.com/new" -ForegroundColor Cyan
    Write-Host ""
    
    $created = Read-Host "Repository created? (y/n)"
    
    if ($created -eq "y" -or $created -eq "Y") {
        $username = Read-Host "GitHub username"
        $repo = Read-Host "Repository name (default: ba-presentation)"
        if (-not $repo) { $repo = "ba-presentation" }
        
        Write-Host ""
        Write-Host "Adding remote..." -ForegroundColor Yellow
        git remote add origin "https://github.com/$username/$repo.git" 2>&1 | Out-Null
        
        if ($LASTEXITCODE -ne 0) {
            git remote set-url origin "https://github.com/$username/$repo.git" 2>&1 | Out-Null
        }
        
        Write-Host "Remote configured: https://github.com/$username/$repo.git" -ForegroundColor Green
        Write-Host ""
    } else {
        Write-Host ""
        Write-Host "Please create the repository first at: https://github.com/new" -ForegroundColor Yellow
        Write-Host "Then run this script again." -ForegroundColor White
        exit
    }
} else {
    Write-Host "Remote found: $remoteUrl" -ForegroundColor Green
    Write-Host ""
}

# Now try to push
Write-Host "Attempting to push..." -ForegroundColor Yellow
Write-Host ""
Write-Host "NOTE: If asked for password, use Personal Access Token:" -ForegroundColor Yellow
Write-Host "  Create token: https://github.com/settings/tokens" -ForegroundColor Cyan
Write-Host "  Scope: repo" -ForegroundColor White
Write-Host ""

git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "SUCCESS! Push completed." -ForegroundColor Green
    Write-Host ""
    Write-Host "Next: Enable GitHub Pages at:" -ForegroundColor Yellow
    if ($remoteUrl -or ($username -and $repo)) {
        if (-not $username) {
            if ($remoteUrl -match "github.com/([^/]+)/([^/]+)") {
                $username = $matches[1]
                $repo = $matches[2]
                $repo = $repo -replace "\.git",""
            }
        }
        if ($username -and $repo) {
            Write-Host "  https://github.com/$username/$repo/settings/pages" -ForegroundColor Cyan
            Write-Host ""
            Write-Host "Site will be at:" -ForegroundColor Green
            Write-Host "  https://$username.github.io/$repo/" -ForegroundColor Cyan
        }
    }
} else {
    Write-Host ""
    Write-Host "Push failed. Common issues:" -ForegroundColor Red
    Write-Host "  1. Authentication - Use Personal Access Token (not password)" -ForegroundColor Yellow
    Write-Host "  2. Repository doesn't exist - Check GitHub" -ForegroundColor Yellow
    Write-Host "  3. Wrong URL - Verify username and repo name" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Try manually:" -ForegroundColor White
    Write-Host "  git push -u origin main" -ForegroundColor Gray
}

Write-Host ""

