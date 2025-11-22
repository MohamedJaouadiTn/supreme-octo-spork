# Git Push Script for LinguaPro
# Run this script after installing Git

Write-Host "🚀 Setting up Git repository for LinguaPro..." -ForegroundColor Green

# Check if git is available
try {
    $gitVersion = git --version
    Write-Host "✅ Git found: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Git is not installed or not in PATH!" -ForegroundColor Red
    Write-Host "Please install Git from: https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host "After installing, restart PowerShell and run this script again." -ForegroundColor Yellow
    exit 1
}

# Navigate to project directory
$projectPath = "C:\Users\mohamed\Desktop\Hackathon\Ai tools"
Set-Location $projectPath

# Initialize git if not already initialized
if (-not (Test-Path .git)) {
    Write-Host "📦 Initializing Git repository..." -ForegroundColor Cyan
    git init
} else {
    Write-Host "✅ Git repository already initialized" -ForegroundColor Green
}

# Add all files
Write-Host "📝 Adding files to staging area..." -ForegroundColor Cyan
git add .

# Check if there are changes to commit
$status = git status --porcelain
if ($status) {
    Write-Host "💾 Creating commit..." -ForegroundColor Cyan
    git commit -m "LinguaPro - AI Language Learning App

Features:
- Full-stack React + Node.js application with TypeScript
- AI-powered chat with Gemini API (bilingual teaching mode)
- Interactive lessons with multiple exercise types (Flashcards, Fill-in-blank, Matching, Multiple Choice, Sentence Order)
- Gamification system (streaks, hearts, badges, leaderboards)
- Text-to-Speech (TTS) support with Web Speech API
- SQLite database for persistent storage
- Responsive mobile-first design
- User authentication and progress tracking
- CEFR level-based curriculum (A1-C2)
- Lesson unlocking system based on performance

Fixed Issues:
- Lesson page rendering and exercise submission
- AI chat integration with Gemini 2.0 Flash API
- Mobile UI improvements
- Database integration
- Heart system for mistakes
- Exercise completion flow"
    
    Write-Host "✅ Commit created successfully!" -ForegroundColor Green
} else {
    Write-Host "ℹ️  No changes to commit" -ForegroundColor Yellow
}

# Check for remote
$remote = git remote -v
if (-not $remote) {
    Write-Host ""
    Write-Host "⚠️  No remote repository configured!" -ForegroundColor Yellow
    Write-Host "To add a remote repository, run:" -ForegroundColor Cyan
    Write-Host "  git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git" -ForegroundColor White
    Write-Host ""
    Write-Host "Or if you want to create a new GitHub repository:" -ForegroundColor Cyan
    Write-Host "  1. Go to https://github.com/new" -ForegroundColor White
    Write-Host "  2. Create a new repository (don't initialize with README)" -ForegroundColor White
    Write-Host "  3. Copy the repository URL" -ForegroundColor White
    Write-Host "  4. Run: git remote add origin YOUR_REPO_URL" -ForegroundColor White
    Write-Host "  5. Run: git branch -M main" -ForegroundColor White
    Write-Host "  6. Run: git push -u origin main" -ForegroundColor White
} else {
    Write-Host "✅ Remote repository configured:" -ForegroundColor Green
    Write-Host $remote -ForegroundColor Cyan
    
    Write-Host ""
    Write-Host "🚀 Pushing to remote repository..." -ForegroundColor Cyan
    git branch -M main
    git push -u origin main
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Successfully pushed to remote repository!" -ForegroundColor Green
    } else {
        Write-Host "❌ Push failed. Check your remote URL and credentials." -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "✨ Done!" -ForegroundColor Green

