# Push LinguaPro to GitHub
# Run this script and provide your repository URL when prompted

Write-Host "🚀 Push LinguaPro to GitHub" -ForegroundColor Green
Write-Host ""

# Check if remote already exists
$remote = git remote -v
if ($remote) {
    Write-Host "Current remote:" -ForegroundColor Cyan
    Write-Host $remote -ForegroundColor White
    Write-Host ""
    $useExisting = Read-Host "Use existing remote? (y/n)"
    if ($useExisting -eq "y" -or $useExisting -eq "Y") {
        Write-Host "Pushing to existing remote..." -ForegroundColor Cyan
        git branch -M main
        git push -u origin main
        exit 0
    }
}

# Get repository URL
Write-Host "Enter your GitHub repository URL:" -ForegroundColor Yellow
Write-Host "Example: https://github.com/yourusername/linguapro.git" -ForegroundColor Gray
$repoUrl = Read-Host "Repository URL"

if ([string]::IsNullOrWhiteSpace($repoUrl)) {
    Write-Host "❌ No URL provided. Exiting." -ForegroundColor Red
    exit 1
}

# Add remote
Write-Host ""
Write-Host "📡 Adding remote repository..." -ForegroundColor Cyan
git remote add origin $repoUrl

if ($LASTEXITCODE -ne 0) {
    Write-Host "⚠️  Remote might already exist. Trying to update..." -ForegroundColor Yellow
    git remote set-url origin $repoUrl
}

# Rename branch to main
Write-Host "🌿 Setting branch to 'main'..." -ForegroundColor Cyan
git branch -M main

# Push to remote
Write-Host "🚀 Pushing to GitHub..." -ForegroundColor Cyan
Write-Host ""
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ Successfully pushed to GitHub!" -ForegroundColor Green
    Write-Host "🔗 Repository: $repoUrl" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "❌ Push failed. Possible reasons:" -ForegroundColor Red
    Write-Host "  - Repository doesn't exist or URL is incorrect" -ForegroundColor Yellow
    Write-Host "  - Authentication required (you may need to use GitHub CLI or Personal Access Token)" -ForegroundColor Yellow
    Write-Host "  - Repository is not empty (if it has a README, pull first)" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "💡 Try:" -ForegroundColor Cyan
    Write-Host "  gh auth login  (if you have GitHub CLI)" -ForegroundColor White
    Write-Host "  Or use a Personal Access Token as password" -ForegroundColor White
}

