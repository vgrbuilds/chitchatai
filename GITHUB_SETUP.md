# Quick Setup for GitHub + Online Build

## Step 1: Initialize Git (Already Done!)
```powershell
cd d:\projects\chitchatai
git init  # ✓ Already done
```

## Step 2: Stage All Files
```powershell
git add .
```

## Step 3: Commit
```powershell
git commit -m "Initial commit: ChitChat AI voice companion app"
```

## Step 4: Create GitHub Repository

1. Go to [github.com/new](https://github.com/new)
2. Repository name: `chitchatai`
3. Description: "Voice companion app with Gemini AI"
4. Keep it **Public** (required for free builds)
5. **DON'T** initialize with README
6. Click "Create repository"

## Step 5: Connect & Push

GitHub will show you commands, but here they are:

```powershell
# Replace YOUR_USERNAME with your GitHub username
git remote add origin https://github.com/YOUR_USERNAME/chitchatai.git
git branch -M main
git push -u origin main
```

Example:
```powershell
git remote add origin https://github.com/john123/chitchatai.git
git branch -M main
git push -u origin main
```

## Step 6: Build on Codemagic

1. Visit [codemagic.io](https://codemagic.io/start/)
2. Click "**Sign up with GitHub**"
3. Authorize Codemagic
4. Click "**Add application**"
5. Select your `chitchatai` repository
6. Choose "**Flutter App**"
7. Click "**Start new build**"
8. Wait 5-10 minutes ⏱️
9. Download APK from "**Artifacts**" tab! 🎉

---

## Alternative: GitHub Actions (Auto-Build)

If you pushed your code to GitHub, it will automatically build APK on every push!

**How to get APK from GitHub Actions:**

1. Go to your repository on GitHub
2. Click "**Actions**" tab
3. Click the latest workflow run
4. Scroll to "**Artifacts**" section
5. Download `chitchat-ai-apk`
6. Unzip and install on your phone!

---

## All Commands in One Place

```powershell
# Navigate to project
cd d:\projects\chitchatai

# Stage all files
git add .

# Commit
git commit -m "Initial commit: ChitChat AI"

# Add GitHub remote (REPLACE YOUR_USERNAME!)
git remote add origin https://github.com/YOUR_USERNAME/chitchatai.git

# Push to GitHub
git branch -M main
git push -u origin main
```

Then visit [codemagic.io](https://codemagic.io) to build your APK!

---

## Need GitHub Account?

Sign up for free: [github.com/signup](https://github.com/signup)

---

**Time to APK:** ~15 minutes (including GitHub signup + Codemagic setup)
