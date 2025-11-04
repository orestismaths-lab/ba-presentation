# PowerShell Script για GitHub Pages Deployment
# Αυτό το script βοηθάει στη γρήγορη ανάπτυξη στο GitHub Pages

Write-Host "=== GitHub Pages Deployment Helper ===" -ForegroundColor Cyan
Write-Host ""

# Έλεγχος αν υπάρχει git repository
if (-not (Test-Path ".git")) {
    Write-Host "Initializing Git repository..." -ForegroundColor Yellow
    git init
    Write-Host "✓ Git repository initialized" -ForegroundColor Green
} else {
    Write-Host "✓ Git repository already exists" -ForegroundColor Green
}

# Έλεγχος αν υπάρχει index.html
if (-not (Test-Path "index.html")) {
    Write-Host ""
    Write-Host "Creating index.html from BA_v1.html..." -ForegroundColor Yellow
    Copy-Item "BA_v1.html" "index.html"
    Write-Host "✓ index.html created" -ForegroundColor Green
} else {
    Write-Host "✓ index.html already exists" -ForegroundColor Green
}

Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Create a new PUBLIC repository on GitHub (https://github.com/new)" -ForegroundColor White
Write-Host "2. Run these commands:" -ForegroundColor White
Write-Host ""
Write-Host "   git add ." -ForegroundColor Yellow
Write-Host "   git commit -m 'Initial commit'" -ForegroundColor Yellow
Write-Host "   git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git" -ForegroundColor Yellow
Write-Host "   git branch -M main" -ForegroundColor Yellow
Write-Host "   git push -u origin main" -ForegroundColor Yellow
Write-Host ""
Write-Host "3. Go to repository Settings → Pages → Deploy from branch → main → Save" -ForegroundColor White
Write-Host "4. Your site will be available at: https://YOUR_USERNAME.github.io/REPO_NAME/" -ForegroundColor Green
Write-Host ""

