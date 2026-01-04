# PowerShell script to prepare iOS project for building from Windows
# This script helps prepare files before building on Mac or cloud service

Write-Host "🚀 Preparing iOS project for build..." -ForegroundColor Green

# Check if Node.js is installed
try {
    $nodeVersion = node --version
    Write-Host "✓ Node.js found: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Node.js not found. Please install from https://nodejs.org" -ForegroundColor Red
    exit 1
}

# Install npm dependencies
Write-Host "`n📦 Installing dependencies..." -ForegroundColor Yellow
npm install

# Copy HTML files
Write-Host "`n📄 Copying HTML files..." -ForegroundColor Yellow
node copy-html.js

# Check if HTML files exist in parent directory
$htmlFiles = @("home.html", "sports.html", "tennis.html")
$parentDir = Split-Path -Parent $PSScriptRoot
$missingFiles = @()

foreach ($file in $htmlFiles) {
    $filePath = Join-Path $parentDir $file
    if (Test-Path $filePath) {
        Write-Host "✓ Found $file" -ForegroundColor Green
    } else {
        Write-Host "⚠ Missing: $file" -ForegroundColor Yellow
        $missingFiles += $file
    }
}

if ($missingFiles.Count -gt 0) {
    Write-Host "`n⚠ Warning: Some HTML files are missing:" -ForegroundColor Yellow
    $missingFiles | ForEach-Object { Write-Host "  - $_" -ForegroundColor Yellow }
}

Write-Host "`n✅ Preparation complete!" -ForegroundColor Green
Write-Host "`nNext steps:" -ForegroundColor Cyan
Write-Host "1. Push to Git repository" -ForegroundColor White
Write-Host "2. Use cloud build service (Codemagic/AppCircle)" -ForegroundColor White
Write-Host "3. Or transfer to Mac and build with Xcode" -ForegroundColor White
Write-Host "`nSee WINDOWS_SETUP.md for detailed instructions." -ForegroundColor Gray

