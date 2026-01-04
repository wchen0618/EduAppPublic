# Codemagic Quick Start - 3 Steps

## 🚀 Get Your App Built in 3 Steps

### Step 1: Connect Repository (2 minutes)

1. Go to [codemagic.io](https://codemagic.io) and sign up
2. Click **"Add application"**
3. Connect your GitHub/GitLab/Bitbucket repository
4. Select **iOS** platform

### Step 2: Add Signing (5 minutes)

1. In Codemagic, go to **Teams** → **Code signing**
2. Click **"Add new"** → **App Store Connect API key**
3. Get key from [App Store Connect](https://appstoreconnect.apple.com):
   - **Users and Access** → **Keys** → **App Store Connect API**
   - Create key with **App Manager** role
   - Download `.p8` file
4. Upload to Codemagic
5. Create group: `app_store_credentials`

### Step 3: Start Build (1 minute)

1. Codemagic detects `codemagic.yaml` automatically
2. Click **"Start new build"**
3. Wait ~10-15 minutes
4. Download IPA from artifacts!

## 📱 Upload to Firebase (Optional)

After build completes:

1. **Download IPA** from Codemagic artifacts
2. Go to [Firebase Console](https://console.firebase.google.com)
3. **App Distribution** → **Upload release**
4. Select IPA file
5. Add testers → **Distribute**

## ✅ That's It!

Your app is built and ready to test!

## 🔧 Need Xcode Project?

If you don't have an Xcode project yet:

1. Create on Mac (or remote Mac):
   - Xcode → New Project → iOS App
   - Name: `EducationApp`
   - Bundle ID: `com.company.testFirebase`
2. Add files from `firebase/` folder
3. Run `pod install` in `firebase/` directory
4. Commit and push to repository

## 📚 Full Guide

See `CODEMAGIC_SETUP.md` for detailed instructions.

---

**Ready? Let's build! 🚀**

