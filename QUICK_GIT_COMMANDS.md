# Quick Git Commands for LinguaPro

## If Git is NOT installed:
1. Download and install from: https://git-scm.com/download/win
2. Restart PowerShell after installation
3. Run: `.\push-to-git.ps1`

## Manual Git Commands:

### 1. Initialize Repository
```powershell
cd "C:\Users\mohamed\Desktop\Hackathon\Ai tools"
git init
```

### 2. Add All Files
```powershell
git add .
```

### 3. Create Commit
```powershell
git commit -m "LinguaPro - AI Language Learning App with full features"
```

### 4. Add Remote (if you have GitHub/GitLab repo)
```powershell
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
```

### 5. Push to Remote
```powershell
git branch -M main
git push -u origin main
```

## Create New GitHub Repository:

1. Go to: https://github.com/new
2. Repository name: `linguapro` (or any name)
3. Description: "AI-powered language learning application"
4. Choose Public or Private
5. **DO NOT** check "Initialize with README"
6. Click "Create repository"
7. Copy the repository URL
8. Run: `git remote add origin YOUR_COPIED_URL`
9. Run: `git push -u origin main`

## Quick Status Check:
```powershell
git status          # See what files changed
git log             # See commit history
git remote -v       # See remote repository
```

