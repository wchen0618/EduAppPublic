# Codemagic Setup Guide for Firebase App

This guide will help you set up Codemagic to automatically build your iOS app and upload it to Firebase App Distribution.

## 🚀 Quick Setup (5 Steps)

### Step 1: Create Codemagic Account

1. Go to [codemagic.io](https://codemagic.io)
2. Sign up with GitHub/GitLab/Bitbucket
3. Connect your repository

### Step 2: Add App Store Connect API Key (For Signing)

1. In Codemagic, go to **Teams** → **Your Team** → **Code signing identities**
2. Click **Add new** → **App Store Connect API key**
3. Get your API key from [App Store Connect](https://appstoreconnect.apple.com):
   - Go to **Users and Access** → **Keys** → **App Store Connect API**
   - Create a new key with **App Manager** role
   - Download the `.p8` file
   - Note the **Key ID** and **Issuer ID**
4. Upload the `.p8` file to Codemagic
5. Add to a **group** named `app_store_credentials`

### Step 3: Configure Firebase Token (Optional - for auto-upload)

1. Get Firebase token:
   ```bash
   npm install -g firebase-tools
   firebase login:ci
   ```
   Copy the token that's displayed

2. In Codemagic, go to **Teams** → **Your Team** → **Environment variables**
3. Create a new variable:
   - **Name**: `FIREBASE_TOKEN`
   - **Value**: Your Firebase token
   - **Group**: `firebase_credentials`
   - **Secure**: ✅ Check this box

### Step 4: Create Xcode Project Structure

Since Codemagic needs an actual Xcode project, you have two options:

#### Option A: Create Xcode Project (Recommended)

1. **On a Mac** (or remote Mac):
   - Open Xcode
   - Create new project: **iOS** → **App**
   - Product Name: `EducationApp`
   - Bundle Identifier: `com.company.testFirebase`
   - Language: Swift
   - Interface: Storyboard

2. **Add Firebase files**:
   - Copy all Swift files from `firebase/` folder
   - Add `GoogleService-Info.plist` to project
   - Copy `Info.plist` settings to your project

3. **Install CocoaPods**:
   ```bash
   cd firebase
   pod init
   # Copy Podfile content
   pod install
   ```

4. **Create workspace structure**:
   ```
   your-repo/
   ├── firebase/
   │   ├── codemagic.yaml
   │   ├── Podfile
   │   └── ... (all your files)
   ├── ios/
   │   └── EducationApp.xcworkspace  (created by pod install)
   └── ...
   ```

#### Option B: Use Existing Structure

If you already have an Xcode project, update `codemagic.yaml` paths accordingly.

### Step 5: Configure Codemagic Workflow

1. In Codemagic, go to **Applications** → **Add application**
2. Select your repository
3. Select **iOS** platform
4. Codemagic will detect `codemagic.yaml` automatically
5. Click **Start new build** to test

## 📝 Configuration Details

### Update codemagic.yaml Variables

Edit `firebase/codemagic.yaml` and update:

```yaml
vars:
  BUNDLE_ID: "com.company.testFirebase"  # Your bundle ID
  FIREBASE_APP_ID: "1:947820711834:ios:1e73e3aad4a565045d3423"  # From Firebase Console
  FIREBASE_PROJECT_ID: "testfirebase-alantik"  # Your Firebase project ID
  XCODE_WORKSPACE: "ios/EducationApp.xcworkspace"  # Path to your workspace
  XCODE_SCHEME: "EducationApp"  # Your Xcode scheme name
```

### Update exportOptions.plist

Edit `firebase/exportOptions.plist`:
- Replace `YOUR_TEAM_ID` with your Apple Developer Team ID
- Replace `YOUR_PROVISIONING_PROFILE_NAME` with your profile name (if using manual signing)

## 🔧 Build Process

Codemagic will automatically:

1. ✅ Install Node.js dependencies
2. ✅ Copy HTML files to iOS bundle
3. ✅ Install CocoaPods
4. ✅ Set up code signing
5. ✅ Build iOS app
6. ✅ Create IPA file
7. ✅ Upload to Firebase App Distribution (if token configured)

## 📱 Getting Your Firebase App ID

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Select your project: `testfirebase-alantik`
3. Go to **App Distribution**
4. Your **App ID** is shown at the top (format: `1:XXXXX:ios:XXXXX`)
5. Or check `GoogleService-Info.plist` → `GOOGLE_APP_ID`

## 🎯 Testing the Build

1. **Push your code** to GitHub/GitLab/Bitbucket
2. **Trigger build** in Codemagic:
   - Manual: Click "Start new build"
   - Automatic: Push to `main` branch (if configured)
3. **Monitor build** in Codemagic dashboard
4. **Download IPA** from artifacts (or check Firebase if auto-uploaded)

## 🔄 Automatic Upload to Firebase

If you configured `FIREBASE_TOKEN`, the build will automatically:
- Upload IPA to Firebase App Distribution
- Notify testers
- Add release notes with build timestamp

## 📋 Manual Upload (Alternative)

If you prefer manual upload:

1. **Download IPA** from Codemagic artifacts
2. **Go to Firebase Console** → App Distribution
3. **Click "Upload release"**
4. **Select IPA file**
5. **Add testers** and distribute

## 🐛 Troubleshooting

### Build Fails: "Workspace not found"
- Check `XCODE_WORKSPACE` path in `codemagic.yaml`
- Ensure workspace is in repository
- Verify path is relative to repository root

### Build Fails: "Scheme not found"
- Check `XCODE_SCHEME` matches your Xcode scheme
- Open workspace in Xcode and verify scheme name

### Build Fails: Code Signing Error
- Verify App Store Connect API key is added
- Check Team ID in `exportOptions.plist`
- Ensure Bundle ID matches in Xcode and Codemagic

### Firebase Upload Fails
- Verify `FIREBASE_TOKEN` is set correctly
- Check `FIREBASE_APP_ID` is correct
- Ensure Firebase App Distribution is enabled

### HTML Files Not Found
- Check `copy-html.js` paths
- Verify HTML files are in repository root
- Check build logs for copy errors

## 📚 Additional Resources

- [Codemagic Documentation](https://docs.codemagic.io)
- [Firebase App Distribution](https://firebase.google.com/docs/app-distribution)
- [Xcode Code Signing Guide](https://developer.apple.com/documentation/xcode/managing-your-app-s-signing-assets)

## ✅ Checklist

Before your first build:

- [ ] Codemagic account created
- [ ] Repository connected
- [ ] App Store Connect API key added
- [ ] Firebase token added (optional)
- [ ] Xcode project created
- [ ] `codemagic.yaml` configured
- [ ] `exportOptions.plist` updated
- [ ] HTML files in repository
- [ ] `GoogleService-Info.plist` in Xcode project
- [ ] First build triggered

---

**Ready to build? Push your code and start your first build! 🚀**

