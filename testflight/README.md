# Education App - TestFlight Setup Guide

This is a sample iOS project structure for distributing your Education App via TestFlight.

## 🪟 Developing on Windows?

**See [QUICK_START.md](QUICK_START.md) for the fastest path, or [WINDOWS_SETUP.md](WINDOWS_SETUP.md) for detailed Windows development instructions.**

The project is now configured to work from Windows using cloud build services or remote Mac access.

## Project Structure

```
testflight/
├── AppDelegate.swift      # Main app delegate
├── ViewController.swift   # Main view controller with WebView
├── Info.plist            # App configuration
└── README.md             # This file
```

## Setup Instructions

### 1. Create Xcode Project

1. Open **Xcode** (version 12.0 or later)
2. Select **File > New > Project**
3. Choose **iOS > App**
4. Fill in the details:
   - **Product Name**: Education App
   - **Team**: Select your Apple Developer team
   - **Organization Identifier**: com.yourcompany (e.g., com.yourname)
   - **Interface**: Storyboard (or SwiftUI if preferred)
   - **Language**: Swift
5. Click **Next** and save the project

### 2. Add Source Files

1. Copy the Swift files from this folder into your Xcode project:
   - `AppDelegate.swift` → Replace the default AppDelegate
   - `ViewController.swift` → Replace or add as new file
   - `Info.plist` → Update your project's Info.plist with these settings

2. In Xcode:
   - Right-click your project folder
   - Select **Add Files to "YourProjectName"**
   - Select the Swift files
   - Make sure **"Copy items if needed"** is checked
   - Click **Add**

### 3. Configure Project Settings

1. Select your project in the navigator
2. Go to **Signing & Capabilities** tab
3. Enable **Automatically manage signing**
4. Select your **Team** (requires Apple Developer account)
5. Set **Bundle Identifier** (e.g., `com.yourcompany.educationapp`)

### 4. Add HTML Files (Optional)

If you want to bundle your HTML files:

1. Copy your HTML files (`home.html`, `sports.html`, `tennis.html`) into the Xcode project
2. In Xcode, drag them into your project
3. Make sure they're added to the **target** (check the box in the dialog)
4. The app will automatically load `home.html` from the bundle

### 5. Build and Archive

1. Select **Product > Destination > Any iOS Device** (or a connected device)
2. Select **Product > Archive**
3. Wait for the archive to complete

### 6. Upload to App Store Connect

1. In the **Organizer** window (Window > Organizer), select your archive
2. Click **Distribute App**
3. Select **App Store Connect**
4. Click **Next** and follow the prompts
5. Select **Upload** (not Export)
6. Complete the upload process

### 7. Configure TestFlight

1. Go to [App Store Connect](https://appstoreconnect.apple.com)
2. Navigate to **My Apps** > Your App > **TestFlight**
3. Wait for processing (usually 10-30 minutes)
4. Add **Internal Testers** (up to 100 users with App Store Connect access)
5. Or add **External Testers** (up to 10,000 users, requires Beta App Review)
6. Invite testers via email or share a public link

## Requirements

- **Xcode** 12.0 or later
- **macOS** 11.0 or later
- **Apple Developer Account** ($99/year)
- **iOS Deployment Target**: iOS 13.0 or later (recommended)

## App Features

- Loads HTML content in a WebView
- Supports both bundled HTML files and remote URLs
- Full-screen web content display
- Navigation support for multiple pages

## Troubleshooting

### Build Errors
- Make sure all Swift files are added to the target
- Check that the deployment target matches your capabilities
- Verify signing certificates are valid

### TestFlight Issues
- Ensure your app passes App Store validation
- Check that all required app icons and launch screens are present
- Verify your Bundle Identifier is unique

### HTML Not Loading
- Check that HTML files are added to the target
- Verify file names match exactly (case-sensitive)
- Check console logs for loading errors

## Next Steps

1. Customize the app icon and launch screen
2. Add more features as needed
3. Test on physical devices before TestFlight
4. Prepare app screenshots and description for App Store

## Resources

- [TestFlight Documentation](https://developer.apple.com/testflight/)
- [App Store Connect Help](https://help.apple.com/app-store-connect/)
- [Xcode Documentation](https://developer.apple.com/documentation/xcode)

---

**Note**: This is a basic template. You may need to adjust the code based on your specific requirements and Xcode version.

