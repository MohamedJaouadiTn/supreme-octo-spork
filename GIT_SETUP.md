# Git Setup and Push Instructions

## Step 1: Install Git (if not installed)

1. Download Git from: https://git-scm.com/download/win
2. Install it with default settings
3. Restart your terminal/PowerShell

## Step 2: Initialize Git Repository

Open PowerShell in the project directory and run:

```powershell
cd "C:\Users\mohamed\Desktop\Hackathon\Ai tools"
git init
```

## Step 3: Configure Git (if first time)

```powershell
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

## Step 4: Add All Files

```powershell
git add .
```

## Step 5: Create Initial Commit

```powershell
git commit -m "Initial commit: LinguaPro - AI Language Learning App

Features:
- Full-stack React + Node.js application
- AI-powered chat with Gemini API
- Interactive lessons with multiple exercise types
- Gamification (streaks, hearts, badges)
- Leaderboards
- TTS (Text-to-Speech) support
- Bilingual teaching mode
- SQLite database
- Responsive mobile design"
```

## Step 6: Add Remote Repository

If you have a GitHub/GitLab repository:

```powershell
git remote add origin https://github.com/yourusername/linguapro.git
```

Or if using SSH:
```powershell
git remote add origin git@github.com:yourusername/linguapro.git
```

## Step 7: Push to Remote

```powershell
git branch -M main
git push -u origin main
```

## Alternative: Create New GitHub Repository

1. Go to https://github.com/new
2. Create a new repository (don't initialize with README)
3. Copy the repository URL
4. Use it in Step 6 above

## Quick Commands Reference

```powershell
# Check status
git status

# Add specific files
git add frontend/src/pages/Lesson.tsx

# Commit changes
git commit -m "Fix lesson page and exercise submission"

# Push to remote
git push

# Pull latest changes
git pull
```

