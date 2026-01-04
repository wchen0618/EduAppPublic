# PowerShell script to upload IPA to Firebase App Distribution
# Requires: firebase-tools (npm install -g firebase-tools)

param(
    [Parameter(Mandatory=$false)]
    [string]$IpaPath = "",
    
    [Parameter(Mandatory=$false)]
    [string]$ReleaseNotes = "New build from Windows"
)

Write-Host "🔥 Firebase App Distribution Upload Script" -ForegroundColor Green
Write-Host "==========================================`n" -ForegroundColor Green

# Check if firebase-tools is installed
try {
    $firebaseVersion = firebase --version
    Write-Host "✓ Firebase CLI found: $firebaseVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Firebase CLI not found!" -ForegroundColor Red
    Write-Host "Install it with: npm install -g firebase-tools" -ForegroundColor Yellow
    Write-Host "Then login with: firebase login" -ForegroundColor Yellow
    exit 1
}

# Check if logged in
try {
    $user = firebase login:list 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-Host "⚠ Not logged in to Firebase. Run: firebase login" -ForegroundColor Yellow
        exit 1
    }
} catch {
    Write-Host "⚠ Please login to Firebase first: firebase login" -ForegroundColor Yellow
    exit 1
}

# Find IPA file if not provided
if ([string]::IsNullOrEmpty($IpaPath)) {
    Write-Host "`n🔍 Searching for IPA file..." -ForegroundColor Yellow
    
    $possiblePaths = @(
        "build\EducationApp.ipa",
        "ios\build\EducationApp.ipa",
        "*.ipa"
    )
    
    $foundIpa = $null
    foreach ($path in $possiblePaths) {
        if (Test-Path $path) {
            $foundIpa = (Resolve-Path $path).Path
            break
        }
    }
    
    if ($null -eq $foundIpa) {
        # Search recursively
        $foundIpa = Get-ChildItem -Path . -Filter "*.ipa" -Recurse -ErrorAction SilentlyContinue | 
                    Select-Object -First 1 -ExpandProperty FullName
    }
    
    if ($null -eq $foundIpa) {
        Write-Host "❌ IPA file not found!" -ForegroundColor Red
        Write-Host "Please provide the path to your IPA file:" -ForegroundColor Yellow
        Write-Host "  .\upload-to-firebase.ps1 -IpaPath 'path\to\app.ipa'" -ForegroundColor Cyan
        exit 1
    }
    
    $IpaPath = $foundIpa
    Write-Host "✓ Found IPA: $IpaPath" -ForegroundColor Green
}

if (-not (Test-Path $IpaPath)) {
    Write-Host "❌ IPA file not found at: $IpaPath" -ForegroundColor Red
    exit 1
}

Write-Host "`n📤 Uploading to Firebase App Distribution..." -ForegroundColor Yellow
Write-Host "   IPA: $IpaPath" -ForegroundColor Gray
Write-Host "   Notes: $ReleaseNotes" -ForegroundColor Gray

# Upload to Firebase App Distribution
$uploadCommand = "firebase appdistribution:distribute `"$IpaPath`" --app `"YOUR_APP_ID`" --release-notes `"$ReleaseNotes`" --groups `"testers`""

Write-Host "`n⚠ IMPORTANT: Update YOUR_APP_ID in this script!" -ForegroundColor Yellow
Write-Host "   Get your App ID from Firebase Console > App Distribution" -ForegroundColor Gray
Write-Host "`nCommand to run:" -ForegroundColor Cyan
Write-Host "   $uploadCommand" -ForegroundColor White

# Uncomment the line below after setting YOUR_APP_ID
# Invoke-Expression $uploadCommand

Write-Host "`n✅ Upload script ready!" -ForegroundColor Green
Write-Host "`nNext steps:" -ForegroundColor Cyan
Write-Host "1. Get your App ID from Firebase Console" -ForegroundColor White
Write-Host "2. Update YOUR_APP_ID in this script" -ForegroundColor White
Write-Host "3. Run the upload command above" -ForegroundColor White
Write-Host "`nOr use the Firebase Console to upload manually." -ForegroundColor Gray

