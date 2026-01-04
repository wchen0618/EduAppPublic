# Quick Start - Get Your App on iPhone from Windows

## 🚀 Fastest Path (5 minutes)

### Step 1: Prepare Files (Windows)
```powershell
cd testflight
.\build-windows.ps1
```

### Step 2: Choose Your Build Method

#### Option A: Codemagic (Recommended - Free tier)
1. Go to [codemagic.io](https://codemagic.io) and sign up
2. Connect your GitHub/GitLab repository
3. Create new app → iOS
4. Use this config:
   ```yaml
   workflows:
     ios-workflow:
       name: iOS Workflow
       max_build_duration: 120
       instance_type: mac_mini_m1
       environment:
         groups:
           - app_store_credentials
         vars:
           XCODE_WORKSPACE: "testflight/ios/App/App.xcworkspace"
           XCODE_SCHEME: "App"
         xcode: 14.1
       scripts:
         - name: Install dependencies
           script: |
             cd testflight
             npm install
             node copy-html.js
         - name: Build and Archive
           script: |
             xcodebuild archive -workspace "$XCODE_WORKSPACE" \
                                -scheme "$XCODE_SCHEME" \
                                -archivePath build/App.xcarchive
         - name: Export IPA
           script: |
             xcodebuild -exportArchive \
                        -archivePath build/App.xcarchive \
                        -exportPath build \
                        -exportOptionsPlist testflight/exportOptions.plist
       artifacts:
         - build/*.ipa
   ```
5. Click "Start new build"
6. Wait ~10-15 minutes
7. Download IPA or auto-upload to TestFlight

#### Option B: GitHub Actions (If you use GitHub)
1. Create `.github/workflows/ios.yml`:
   ```yaml
   name: Build iOS
   on:
     push:
       branches: [ main ]
   jobs:
     build:
       runs-on: macos-latest
       steps:
         - uses: actions/checkout@v3
         - name: Setup Xcode
           uses: maxim-lobanov/setup-xcode@v1
           with:
             xcode-version: latest-stable
         - name: Build
           run: |
             cd testflight
             npm install
             node copy-html.js
             # Add your build commands here
   ```

#### Option C: Remote Mac (If you have access)
1. Use Remote Desktop to connect to Mac
2. Open Xcode
3. Open `testflight/ios/App/App.xcworkspace`
4. Product → Archive
5. Distribute to TestFlight

## 📱 Testing on Your iPhone

### Via TestFlight (Recommended)
1. Build completes → Uploads to App Store Connect
2. Go to [appstoreconnect.apple.com](https://appstoreconnect.apple.com)
3. My Apps → Your App → TestFlight
4. Add internal/external testers
5. Install TestFlight app on iPhone
6. Accept invitation → Install app

### Direct Install (Development)
1. Connect iPhone via USB
2. On Mac: Xcode → Select iPhone → Run
3. Or use AltStore/3uTools (Windows)

## ⚙️ Configuration Needed

### Before First Build:
1. **Apple Developer Account** ($99/year)
   - Sign up at [developer.apple.com](https://developer.apple.com)

2. **App Store Connect Setup**:
   - Create new app in App Store Connect
   - Get Bundle ID (e.g., `com.yourname.educationapp`)
   - Update `Info.plist` with your Bundle ID

3. **Signing Certificates**:
   - Cloud services handle this automatically
   - Or generate in Xcode → Preferences → Accounts

## 🔧 Troubleshooting

**"HTML files not loading"**
- Make sure `copy-html.js` ran successfully
- Check files are in `ios/App/App/` folder
- Verify file names match exactly

**"Build failed"**
- Check Bundle ID is unique
- Verify signing certificates
- Check Xcode version compatibility

**"Can't upload to TestFlight"**
- Ensure app passes validation
- Check all required metadata is filled
- Verify Apple Developer account is active

## 📞 Need Help?

- See `WINDOWS_SETUP.md` for detailed instructions
- See `README.md` for general setup
- Check cloud service documentation (Codemagic/AppCircle)

---

**Pro Tip**: Use Codemagic's free tier to get started quickly. It handles all the Mac/Xcode complexity for you!

