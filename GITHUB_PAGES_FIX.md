# GitHub Pages Deployment Issues - Troubleshooting Guide

## Issues Identified and Fixed

### 1. **Path Resolution Issues**
**Problem**: Asset paths not working correctly when deployed to GitHub Pages
**Solution**: Fixed all asset paths to use proper relative paths:
- Root files: `./assets/css/style.css` instead of `assets/css/style.css`
- Pages directory: `../assets/css/style.css` for relative navigation

### 2. **Case Sensitivity**
**Problem**: GitHub Pages is case-sensitive, Windows development is not
**Solution**: Verify all file references match exact case

### 3. **Firebase Configuration**
**Problem**: Firebase might not work with GitHub Pages domain
**Solution**: Update Firebase console to allow GitHub Pages domain

### 4. **Missing GitHub Pages Configuration**
**Problem**: No Jekyll configuration for GitHub Pages
**Solution**: Added `_config.yml` file

## Steps to Fix the Deployment

### Step 1: Repository Settings
1. Go to your GitHub repository settings
2. Navigate to "Pages" section
3. Set source to "Deploy from a branch"
4. Select "main" or "master" branch
5. Select "/ (root)" folder

### Step 2: Firebase Configuration
1. Go to Firebase Console (https://console.firebase.google.com)
2. Select your project: "nextjs-fitness"
3. Go to Authentication > Settings > Authorized domains
4. Add your GitHub Pages domain: `username.github.io`
5. If using custom domain, add that too

### Step 3: Verify Domain in Firebase
Your GitHub Pages URL should be: `https://jacobpillai.github.io/fitrition/`
Make sure this domain is authorized in Firebase.

### Step 4: Check Repository Name
Ensure your repository name exactly matches the paths:
- If repo is `fitrition`, URL will be `/fitrition/`
- If repo is `Fitrition`, URL will be `/Fitrition/`

### Step 5: Test Locally
Before deploying, test locally:
```bash
# Start a local server
python -m http.server 8000
# OR
npx http-server
```

### Common Issues and Solutions

#### Issue: CSS/JS files not loading
- Check browser developer tools Network tab
- Verify paths are correct (case-sensitive)
- Ensure files exist in the repository

#### Issue: Firebase authentication not working
- Check Firebase console for authorized domains
- Verify API keys are correct
- Check browser console for errors

#### Issue: Images not displaying
- Verify image files exist in `assets/images/`
- Check file names match exactly (case-sensitive)
- Ensure paths are correct

#### Issue: Navigation links broken
- Verify all HTML files exist
- Check relative paths in navigation
- Test all links manually

### Files Modified
- `index.html` - Fixed asset paths
- `pages/*.html` - Fixed relative paths
- `_config.yml` - Added Jekyll configuration
- `fix_github_paths.ps1` - PowerShell script for path fixing
- `.github/workflows/deploy.yml` - GitHub Actions workflow

### Next Steps
1. Commit and push all changes
2. Wait for GitHub Pages to rebuild (can take a few minutes)
3. Test the live site
4. Check browser console for any remaining errors
5. Verify Firebase functionality works with the new domain

### Debugging Commands
```bash
# Check if files are being served correctly
curl -I https://jacobpillai.github.io/fitrition/assets/css/style.css

# Check main page
curl -I https://jacobpillai.github.io/fitrition/
```
