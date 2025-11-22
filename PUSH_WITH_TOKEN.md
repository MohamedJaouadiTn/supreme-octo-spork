# Push to GitHub with Personal Access Token

## Quick Steps:

1. **Create Personal Access Token:**
   - Go to: https://github.com/settings/tokens
   - Click "Generate new token" → "Generate new token (classic)"
   - Name: "LinguaPro Push"
   - Expiration: 90 days (or your choice)
   - **Select scope: `repo`** (check the box)
   - Click "Generate token"
   - **COPY THE TOKEN IMMEDIATELY** (you won't see it again!)

2. **Update remote URL with token:**
   ```powershell
   cd "C:\Users\mohamed\Desktop\Hackathon\Ai tools"
   git remote set-url origin https://YOUR_TOKEN@github.com/MohamedJaouadi2008/aitutor.git
   ```

3. **Push:**
   ```powershell
   git push -u origin main
   ```

## Alternative: Use GitHub CLI

```powershell
gh auth login
# Follow the prompts, choose "GitHub.com" and "HTTPS"
# Then:
git push -u origin main
```

