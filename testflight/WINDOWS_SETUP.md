# Windows Development Setup for iOS TestFlight

This guide will help you develop and test your iOS app on your iPhone from a Windows environment.

## 🎯 Overview

Since iOS development typically requires macOS and Xcode, we'll use one of these approaches:
1. **Cloud Build Services** (Recommended) - Build iOS apps from Windows
2. **Remote macOS** - Access a Mac in the cloud
3. **Capacitor** - Cross-platform framework (still needs Mac for final build)

## Option 1: Cloud Build Services (Easiest)

### Using Codemagic (Free tier available)

1. **Sign up** at [codemagic.io](https://codemagic.io)
2. **Connect your repository** (GitHub/GitLab/Bitbucket)
3. **Create a workflow**:
   ```yaml
   # codemagic.yaml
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
         - name: Copy HTML files
           script: |
             cd testflight
             node copy-html.js
         - name: Build iOS
           script: |
             xcodebuild build -workspace "$XCODE_WORKSPACE" -scheme "$XCODE_SCHEME" -configuration Release
         - name: Archive iOS
           script: |
             xcodebuild archive -workspace "$XCODE_WORKSPACE" -scheme "$XCODE_SCHEME" -archivePath build/App.xcarchive
         - name: Export IPA
           script: |
             xcodebuild -exportArchive -archivePath build/App.xcarchive -exportPath build -exportOptionsPlist exportOptions.plist
       artifacts:
         - build/*.ipa
       publishing:
         email:
           recipients:
             - your-email@example.com
   ```

### Using AppCircle (Alternative)

1. Sign up at [appcircle.io](https://appcircle.io)
2. Connect your repository
3. Configure iOS build settings
4. Build and download IPA file

## Option 2: Remote macOS Access

### Using MacStadium or AWS EC2 Mac

1. **Rent a Mac** from:
   - [MacStadium](https://www.macstadium.com) - $99/month
   - [AWS EC2 Mac](https://aws.amazon.com/ec2/instance-types/mac/) - Pay per hour
   - [MacinCloud](https://www.macincloud.com) - Various plans

2. **Connect via Remote Desktop**:
   - Use Microsoft Remote Desktop or VNC
   - Install Xcode on the remote Mac
   - Build and archive your app
   - Upload to TestFlight

### Quick Setup on Remote Mac

```bash
# On remote Mac
cd /path/to/your/project
cd testflight

# Install Xcode Command Line Tools
xcode-select --install

# Open project in Xcode
open ios/App/App.xcworkspace

# Or build from command line
xcodebuild -workspace ios/App/App.xcworkspace \
           -scheme App \
           -configuration Release \
           -archivePath build/App.xcarchive \
           archive
```

## Option 3: Using Capacitor (Hybrid Approach)

### Setup Capacitor (Works on Windows)

1. **Install Node.js** (if not already installed)
   - Download from [nodejs.org](https://nodejs.org)

2. **Install Capacitor CLI**:
   ```bash
   cd testflight
   npm install
   ```

3. **Initialize Capacitor** (if not done):
   ```bash
   npx cap init
   npx cap add ios
   ```

4. **Copy HTML files**:
   ```bash
   node copy-html.js
   ```

5. **Sync to iOS**:
   ```bash
   npx cap sync ios
   ```

6. **Open in Xcode** (requires Mac):
   ```bash
   npx cap open ios
   ```

## Option 4: Direct Xcode Project (Manual Setup)

### Step 1: Prepare Files on Windows

1. Copy your HTML files to the iOS project:
   ```bash
   # In PowerShell
   cd testflight
   node copy-html.js
   ```

2. Or manually copy:
   - Copy `home.html`, `sports.html`, `tennis.html` from parent directory
   - Paste into `ios/App/App/` folder in Xcode

### Step 2: Build on Mac (Remote or Local)

1. **Open Xcode**:
   - Open `ios/App/App.xcworkspace` (or `.xcodeproj`)

2. **Add HTML files to project**:
   - Drag HTML files into Xcode project navigator
   - Check "Copy items if needed"
   - Add to target

3. **Configure Signing**:
   - Select your project in navigator
   - Go to "Signing & Capabilities"
   - Select your Team
   - Enable "Automatically manage signing"

4. **Build and Archive**:
   - Select "Any iOS Device" as destination
   - Product > Archive
   - Wait for archive to complete

5. **Upload to TestFlight**:
   - In Organizer, click "Distribute App"
   - Select "App Store Connect"
   - Follow the upload process

## Quick Test on iPhone (Without TestFlight)

### Using Xcode (Requires Mac)

1. Connect iPhone via USB
2. Trust the computer on iPhone
3. In Xcode, select your iPhone as destination
4. Click Run (▶️)
5. App installs directly on iPhone

### Using 3uTools or AltStore (Windows Alternative)

1. Build IPA file (using cloud service or remote Mac)
2. Use **3uTools** or **AltStore** to install on iPhone
3. Note: Requires Apple Developer account for signing

## Recommended Workflow for Windows

### Daily Development:
1. Edit HTML files on Windows
2. Test in browser
3. Commit to Git

### Building for TestFlight:
1. Push to GitHub/GitLab
2. Use Codemagic or AppCircle to build
3. Automatically upload to TestFlight
4. Test on iPhone via TestFlight app

## File Structure

```
testflight/
├── ios/                    # iOS project (generated by Capacitor or Xcode)
│   └── App/
│       └── App/
│           ├── home.html   # Your HTML files (copied here)
│           ├── sports.html
│           └── tennis.html
├── AppDelegate.swift
├── ViewController.swift
├── SceneDelegate.swift
├── Info.plist
├── package.json
├── capacitor.config.ts
├── copy-html.js
└── README.md
```

## Troubleshooting

### HTML files not loading?
- Check that files are added to Xcode target
- Verify file names match exactly (case-sensitive)
- Check console logs in Xcode

### Build errors?
- Ensure all Swift files are in the target
- Check signing certificates are valid
- Verify deployment target (iOS 13.0+)

### Can't access Mac?
- Use cloud build services (Codemagic/AppCircle)
- Consider MacStadium or AWS EC2 Mac
- Use GitHub Actions with macOS runner (if you have GitHub)

## Next Steps

1. Choose your preferred option (cloud build recommended)
2. Set up the build pipeline
3. Test the build process
4. Upload to TestFlight
5. Invite testers

## Resources

- [Codemagic Documentation](https://docs.codemagic.io)
- [AppCircle Documentation](https://docs.appcircle.io)
- [Capacitor Documentation](https://capacitorjs.com/docs)
- [TestFlight Guide](https://developer.apple.com/testflight/)

---

**Note**: The easiest path from Windows is using a cloud build service like Codemagic, which handles the entire build and upload process automatically.

