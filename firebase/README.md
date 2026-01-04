# Education App - Firebase App Distribution Setup

This project uses [Firebase App Distribution](https://firebase.google.com/products/app-distribution) to distribute your iOS app to testers. **Perfect for Windows developers** - you can upload IPA files directly without needing macOS/Xcode!

## 🎯 Why Firebase App Distribution?

- ✅ **Works on Windows** - Upload IPA files directly
- ✅ **No macOS required** - Build on cloud services, upload from Windows
- ✅ **Free tier available** - Up to 100 testers
- ✅ **Easy setup** - Simple web interface
- ✅ **Automatic updates** - Testers get notified of new builds

## 📋 Prerequisites

1. **Firebase Account** (free)
   - Sign up at [firebase.google.com](https://firebase.google.com)
   
2. **Apple Developer Account** ($99/year)
   - Required to sign iOS apps
   - Get from [developer.apple.com](https://developer.apple.com)

3. **Node.js** (for Firebase CLI)
   - Download from [nodejs.org](https://nodejs.org)

## 🚀 Quick Start

### Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Click **"Add project"**
3. Enter project name: "Education App"
4. Enable Google Analytics (optional)
5. Click **"Create project"**

### Step 2: Add iOS App to Firebase

1. In Firebase Console, click **"Add app"** → iOS
2. Enter your **Bundle ID** (e.g., `com.yourcompany.educationapp`)
3. Enter **App nickname**: "Education App"
4. Click **"Register app"**
5. Download **GoogleService-Info.plist**
6. Place it in your Xcode project (see Step 4)

### Step 3: Enable App Distribution

1. In Firebase Console, go to **"App Distribution"** (under "Release & Monitor")
2. Click **"Get started"**
3. Follow the setup wizard
4. Note your **App ID** (you'll need this for uploads)

### Step 4: Setup Xcode Project

1. **Open Xcode** (on Mac or remote Mac)
2. Create new iOS App project:
   - Product Name: Education App
   - Team: Your Apple Developer team
   - Bundle Identifier: Match Firebase (e.g., `com.yourcompany.educationapp`)
   - Language: Swift
   - Interface: Storyboard

3. **Add Firebase files**:
   - Copy `AppDelegate.swift`, `ViewController.swift`, `SceneDelegate.swift` to your project
   - Copy `Info.plist` settings to your project's Info.plist
   - Add `GoogleService-Info.plist` to your project (drag into Xcode)

4. **Install Firebase SDK**:
   ```bash
   # In your project directory
   pod init
   # Edit Podfile (copy from this folder)
   pod install
   ```

5. **Add HTML files**:
   ```bash
   node copy-html.js
   ```
   Or manually copy `home.html`, `sports.html`, `tennis.html` to your Xcode project

### Step 5: Build IPA File

#### Option A: Using Xcode (Mac)
1. Select **Product > Destination > Any iOS Device**
2. **Product > Archive**
3. In Organizer, click **"Distribute App"**
4. Select **"Ad Hoc"** or **"Development"**
5. Export IPA file

#### Option B: Using Cloud Build (Windows)
1. Use Codemagic, AppCircle, or GitHub Actions
2. Build IPA file
3. Download to Windows

### Step 6: Upload to Firebase App Distribution

#### Method 1: Using Firebase Console (Easiest)
1. Go to Firebase Console > App Distribution
2. Click **"Upload release"**
3. Select your IPA file
4. Add release notes
5. Select tester groups
6. Click **"Distribute"**

#### Method 2: Using Firebase CLI (Windows)
```powershell
# Install Firebase CLI
npm install -g firebase-tools

# Login
firebase login

# Upload (replace YOUR_APP_ID with your actual App ID)
firebase appdistribution:distribute "path\to\app.ipa" `
  --app "YOUR_APP_ID" `
  --release-notes "New build from Windows" `
  --groups "testers"
```

Or use the provided script:
```powershell
.\upload-to-firebase.ps1 -IpaPath "path\to\app.ipa" -ReleaseNotes "New build"
```

### Step 7: Add Testers

1. In Firebase Console > App Distribution
2. Go to **"Testers & Groups"**
3. Click **"Add tester"** or **"Create group"**
4. Add email addresses
5. Testers will receive invitation emails

### Step 8: Test on iPhone

1. Tester receives email invitation
2. Click **"Download TestFlight"** (or use Firebase link)
3. Install the app
4. Open and test!

## 📁 Project Structure

```
firebase/
├── AppDelegate.swift              # Firebase initialization
├── ViewController.swift            # Main view with App Distribution check
├── SceneDelegate.swift            # Scene management
├── Info.plist                     # App configuration
├── GoogleService-Info.plist.template  # Firebase config template
├── Podfile                        # CocoaPods dependencies
├── package.json                   # Node.js dependencies
├── copy-html.js                   # Script to copy HTML files
├── upload-to-firebase.ps1        # PowerShell upload script
└── README.md                      # This file
```

## 🔧 Configuration

### GoogleService-Info.plist

1. Download from Firebase Console
2. Place in your Xcode project root
3. Add to target in Xcode
4. **DO NOT** commit to Git (add to .gitignore)

### Bundle Identifier

Make sure your Bundle ID matches:
- Xcode project settings
- Firebase iOS app registration
- Apple Developer account

### App ID

Find your App ID in:
- Firebase Console > App Distribution > Your App
- Use this ID for CLI uploads

## 🚀 Automated Workflow (Windows)

### Using GitHub Actions

Create `.github/workflows/firebase-distribution.yml`:

```yaml
name: Build and Distribute

on:
  push:
    branches: [ main ]

jobs:
  build-and-distribute:
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Xcode
        uses: maxim-lobanov/setup-xcode@v1
        with:
          xcode-version: latest-stable
      
      - name: Install CocoaPods
        run: |
          cd firebase
          pod install
      
      - name: Build IPA
        run: |
          # Your build commands here
          xcodebuild archive ...
      
      - name: Upload to Firebase
        uses: wzieba/Firebase-Distribution-Github-Action@v1
        with:
          app: ${{ secrets.FIREBASE_APP_ID }}
          token: ${{ secrets.FIREBASE_TOKEN }}
          groups: testers
          file: path/to/app.ipa
```

## 📱 Testing Features

The app includes:
- ✅ **Automatic update checking** - Prompts users when new version available
- ✅ **Tester authentication** - Signs in testers automatically
- ✅ **HTML content loading** - Loads your education app content
- ✅ **Error handling** - Graceful fallbacks if files missing

## 🐛 Troubleshooting

### "Firebase not initialized"
- Check `GoogleService-Info.plist` is in project
- Verify Bundle ID matches Firebase
- Check Firebase SDK is installed (CocoaPods)

### "IPA upload failed"
- Verify App ID is correct
- Check IPA is properly signed
- Ensure Firebase CLI is logged in

### "HTML files not loading"
- Run `node copy-html.js`
- Check files are added to Xcode target
- Verify file names match exactly

### "Can't install on iPhone"
- Check device UDID is registered
- Verify provisioning profile includes device
- For Ad Hoc: Add device to Apple Developer portal

## 📚 Resources

- [Firebase App Distribution Docs](https://firebase.google.com/docs/app-distribution)
- [Firebase Console](https://console.firebase.google.com)
- [Firebase CLI Reference](https://firebase.google.com/docs/cli)
- [Apple Developer Portal](https://developer.apple.com)

## 🎉 Next Steps

1. ✅ Set up Firebase project
2. ✅ Build your first IPA
3. ✅ Upload to App Distribution
4. ✅ Add testers
5. ✅ Test on iPhone
6. ✅ Iterate and improve!

---

**Happy Testing! 🚀**

For Windows-specific help, see the upload script comments or Firebase documentation.

