# Required Project Structure for Codemagic

Codemagic needs a specific project structure to build your iOS app. Here's what you need:

## 📁 Recommended Structure

```
your-repository/
├── firebase/
│   ├── codemagic.yaml          # Codemagic configuration
│   ├── Podfile                  # CocoaPods dependencies
│   ├── AppDelegate.swift
│   ├── ViewController.swift
│   ├── SceneDelegate.swift
│   ├── Info.plist
│   ├── GoogleService-Info.plist
│   ├── copy-html.js
│   └── exportOptions.plist
├── ios/                         # Xcode project folder
│   ├── EducationApp.xcworkspace # Created by 'pod install'
│   ├── EducationApp.xcodeproj
│   └── EducationApp/            # Your app target
│       ├── AppDelegate.swift
│       ├── ViewController.swift
│       ├── SceneDelegate.swift
│       ├── Info.plist
│       ├── GoogleService-Info.plist
│       └── home.html            # Copied by copy-html.js
├── home.html                    # Source HTML files
├── sports.html
└── tennis.html
```

## 🔧 Setup Steps

### 1. Create Xcode Project

On a Mac (or remote Mac):

```bash
# Open Xcode
# File → New → Project
# iOS → App
# Product Name: EducationApp
# Bundle Identifier: com.company.testFirebase
# Language: Swift
# Interface: Storyboard
```

### 2. Organize Files

**Option A: Xcode Project in `ios/` folder (Recommended)**

```
your-repo/
├── ios/
│   └── EducationApp.xcodeproj
└── firebase/
    └── (all config files)
```

**Option B: Xcode Project in `firebase/ios/` folder**

```
your-repo/
└── firebase/
    ├── ios/
    │   └── EducationApp.xcodeproj
    └── (all config files)
```

### 3. Install CocoaPods

```bash
cd firebase  # or wherever your Podfile is
pod install
```

This creates `EducationApp.xcworkspace` - **always use the workspace, not the .xcodeproj!**

### 4. Update codemagic.yaml

Update the `XCODE_WORKSPACE` path based on your structure:

```yaml
vars:
  XCODE_WORKSPACE: "ios/EducationApp.xcworkspace"  # If project in ios/
  # OR
  XCODE_WORKSPACE: "firebase/ios/EducationApp.xcworkspace"  # If project in firebase/ios/
```

### 5. Add Files to Xcode

1. **Swift files**: Copy from `firebase/` to your Xcode project
2. **GoogleService-Info.plist**: Add to Xcode project (drag & drop)
3. **HTML files**: Will be copied automatically by `copy-html.js`

### 6. Configure Build Settings

In Xcode:
- **Signing & Capabilities**: Enable automatic signing
- **Bundle Identifier**: `com.company.testFirebase`
- **Deployment Target**: iOS 13.0 or later

## ✅ Verification Checklist

Before pushing to Codemagic:

- [ ] Xcode project created
- [ ] Podfile in correct location
- [ ] `pod install` completed successfully
- [ ] `.xcworkspace` file exists (not just `.xcodeproj`)
- [ ] All Swift files added to Xcode target
- [ ] `GoogleService-Info.plist` added to project
- [ ] `codemagic.yaml` paths updated correctly
- [ ] HTML files in repository root
- [ ] Test build locally (if possible)

## 🚨 Common Issues

### "Workspace not found"
- Check `XCODE_WORKSPACE` path in `codemagic.yaml`
- Ensure you're using `.xcworkspace`, not `.xcodeproj`
- Verify workspace is committed to Git

### "Scheme not found"
- Open workspace in Xcode
- Check scheme name matches `XCODE_SCHEME` in `codemagic.yaml`
- Ensure scheme is shared (File → Workspace Settings → Shared)

### "Podfile not found"
- Verify Podfile location
- Update script paths in `codemagic.yaml`
- Check Podfile is committed to Git

## 📝 Quick Test

Test your structure locally (if you have Mac):

```bash
# Navigate to project
cd ios  # or firebase/ios

# Build
xcodebuild -workspace EducationApp.xcworkspace \
           -scheme EducationApp \
           -configuration Release \
           -sdk iphoneos \
           build

# If this works, Codemagic should work too!
```

---

**Need help? Check `CODEMAGIC_SETUP.md` for detailed instructions.**

