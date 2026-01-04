# Quick Start - Firebase App Distribution

## 🚀 Get Your App on iPhone in 5 Steps (Windows-Friendly!)

### Step 1: Create Firebase Project (2 minutes)

1. Go to [console.firebase.google.com](https://console.firebase.google.com)
2. Click **"Add project"**
3. Name it "Education App"
4. Click **"Create project"**

### Step 2: Add iOS App (1 minute)

1. Click **"Add app"** → iOS icon
2. Bundle ID: `com.yourcompany.educationapp` (use your own)
3. Download **GoogleService-Info.plist**
4. Save it - you'll need it for Xcode

### Step 3: Enable App Distribution (30 seconds)

1. In Firebase Console, click **"App Distribution"** (left menu)
2. Click **"Get started"**
3. Note your **App ID** (shown on screen)

### Step 4: Build IPA File

#### Option A: Cloud Build (Recommended for Windows)
- Use Codemagic, AppCircle, or GitHub Actions
- Build IPA automatically
- Download to your computer

#### Option B: Remote Mac
- Connect to Mac via Remote Desktop
- Build in Xcode
- Export IPA file

### Step 5: Upload & Test (2 minutes)

#### Via Firebase Console (Easiest):
1. Go to Firebase Console > App Distribution
2. Click **"Upload release"**
3. Select your IPA file
4. Add release notes: "First build"
5. Click **"Distribute"**
6. Add your email as tester
7. Check your email → Install on iPhone!

#### Via Command Line:
```powershell
# Install Firebase CLI
npm install -g firebase-tools

# Login
firebase login

# Upload (replace YOUR_APP_ID)
firebase appdistribution:distribute "app.ipa" `
  --app "YOUR_APP_ID" `
  --release-notes "First build" `
  --testers "your-email@example.com"
```

## 📱 Install on iPhone

1. Check your email for Firebase invitation
2. Click the download link
3. Install the app
4. Trust the developer (Settings > General > VPN & Device Management)
5. Open and test!

## ✅ That's It!

Your app is now on your iPhone via Firebase App Distribution!

## 🔄 Next Build

Just repeat Step 4-5:
1. Build new IPA
2. Upload to Firebase
3. Testers get automatic notification

## 💡 Pro Tips

- **Free tier**: Up to 100 testers
- **No App Store needed**: Direct distribution
- **Works on Windows**: Upload IPA files directly
- **Automatic updates**: Testers notified of new builds

## 🆘 Need Help?

- See `README.md` for detailed instructions
- Firebase Docs: [firebase.google.com/docs/app-distribution](https://firebase.google.com/docs/app-distribution)
- Check upload script: `upload-to-firebase.ps1`

---

**Ready to test? Let's go! 🚀**

