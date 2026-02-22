# 🚀 Argho - GitHub Actions Setup Guide

This guide will help you set up automatic builds for Android and iOS using GitHub Actions (completely FREE).

## ⚡ Quick Start (5 minutes)

### Step 1: Create a GitHub Account

- Go to https://github.com/signup
- Sign up for a **FREE** account
- Verify your email

### Step 2: Create a New Repository

1. Click the **+** icon in the top-right corner
2. Select **New repository**
3. Fill in the details:
   - **Repository name**: `argho` (or any name)
   - **Description**: `Chemical Inventory Management App`
   - **Visibility**: Select **Public** ⭐ (Important for free builds!)
   - Click **Create repository**

### Step 3: Push Your Project to GitHub

Open PowerShell/Command Prompt in your project folder and run:

```bash
cd "c:\Users\Rashik Mahmud\Desktop\chemical inventory\flutter"

git init
git add .
git commit -m "Initial commit - ChemTrack Flutter app"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/chemtrack.git
git push -u origin main
```

**Replace `YOUR_USERNAME` with your GitHub username!**

### Step 4: Watch the Magic Happen! 🎉

1. Go to your GitHub repository
2. Click the **Actions** tab
3. Watch the builds run automatically!

The workflow will:

- ✅ Set up Flutter SDK
- ✅ Download dependencies
- ✅ Run code analysis
- ✅ Build Android APK
- ✅ Build iOS IPA
- Both jobs run in parallel (faster!)

---

## 📥 Downloading Your Builds

### After the Build Completes:

1. Go to **Actions** tab
2. Click on the most recent successful workflow
3. Scroll down to **Artifacts**
4. Download:
   - **chemtrack-apk** → Install on Android phones
   - **chemtrack-ipa** → Install on iOS devices

### Installing on Phones:

**Android (APK):**

- Transfer `chemtrack.apk` to your Android phone
- Open file manager → Tap the APK file
- Click "Install"

**iOS (IPA):**

- Download on Mac/iPhone or use TestFlight
- Or use a service like AppHive, Diawi, or Testflight
- More details: https://docs.flutter.dev/deployment/ios

---

## 📋 What Gets Built Automatically

Every time you push code to GitHub:

```
┌─────────────────┐
│  Push to GitHub │
└────────┬────────┘
         │
    ┌────▼─────┐
    │  Actions │
    └────┬─────┘
         │
    ┌────┴─────────┬──────────────┐
    │              │              │
┌───▼────┐    ┌───▼────┐    ┌───▼────┐
│ Analyze│    │Build APK│   │Build IPA│
│  Code  │    │(Android)│   │  (iOS) │
└────────┘    └────────┘    └────────┘
```

**Build Time:**

- Flutter setup: ~2 minutes
- Android APK: ~8-10 minutes
- iOS IPA: ~15-20 minutes
- Total: ~20-25 minutes per push

---

## 🔄 Continuous Builds

After your initial setup, every time you:

- 📝 Make code changes
- 🔀 Push to GitHub
- ✅ Submit a pull request

...the builds happen **automatically for FREE**!

---

## 📊 GitHub Actions Benefits

✅ **FREE** - Unlimited builds for public repos  
✅ **Automatic** - No manual building needed  
✅ **Fast** - Runs in parallel (Android + iOS simultaneously)  
✅ **Cloud-based** - Builds on GitHub's servers, not your machine  
✅ **No Mac needed** - iOS builds on the cloud!

---

## 🐛 Troubleshooting

### Build Failed?

1. Click the failed workflow
2. Click the failed job
3. Read the error message
4. Common issues:
   - Invalid code syntax
   - Missing dependencies
   - Check your `pubspec.yaml`

### How to Fix:

```bash
# Fix any issues locally first
flutter pub get
flutter analyze
flutter run

# Then push to GitHub
git add .
git commit -m "Fix: [describe fix]"
git push
```

---

## 🔐 Security Note

Your code is **public** because:

- ✅ Free builds require public repositories
- ✅ Only your code is public (no secrets)
- ✅ Great for open-source projects!

If you want private repos with free builds, use:

- **Codemagic** (Flutter-specific, free tier: 500 build min/month)
- **GitHub Actions** (private repos if you have Pro account)

---

## 📱 Installing the Built Apps

### Android (APK):

1. Enable "Unknown Sources" in Settings → Security
2. Transfer `chemtrack.apk` to phone
3. Tap to install
4. Done! 🎉

### iOS (IPA):

**Option 1: TestFlight (Apple's free testing)**

1. https://testflight.apple.com
2. Invite testers
3. Distribute builds

**Option 2: Third-party (Diawi, AppHive)**

1. Upload IPA to service
2. Share link with testers
3. Install via Safari

---

## ✨ Next Steps

1. **Test the app locally first:**

   ```bash
   flutter run
   ```

2. **Create GitHub repo and push**

3. **Download your first builds** from Actions

4. **Share with friends!** 🎉

---

## 📞 Need Help?

- Flutter Docs: https://docs.flutter.dev
- GitHub Actions: https://docs.github.com/en/actions
- flutter_tools issues: https://github.com/flutter/flutter/issues

---

## ✅ Checklist

- [ ] Created GitHub account
- [ ] Created repository (PUBLIC!)
- [ ] Initialized git locally
- [ ] Pushed project to GitHub
- [ ] GitHub Actions started building
- [ ] Downloaded APK artifact
- [ ] Downloaded IPA artifact
- [ ] Installed on Android device
- [ ] Installed on iOS device

**Congratulations! You're all set! 🚀**
