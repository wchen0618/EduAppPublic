const fs = require('fs');
const path = require('path');

// Copy HTML files from parent directory to iOS app bundle
const sourceDir = path.join(__dirname, '..');
const targetDir = path.join(__dirname, 'ios', 'App', 'App');

const htmlFiles = ['home.html', 'sports.html', 'tennis.html'];

// Create target directory if it doesn't exist
if (!fs.existsSync(targetDir)) {
    fs.mkdirSync(targetDir, { recursive: true });
}

htmlFiles.forEach(file => {
    const sourcePath = path.join(sourceDir, file);
    const targetPath = path.join(targetDir, file);
    
    if (fs.existsSync(sourcePath)) {
        fs.copyFileSync(sourcePath, targetPath);
        console.log(`✓ Copied ${file} to iOS bundle`);
    } else {
        console.log(`⚠ File not found: ${file}`);
    }
});

console.log('\n✓ HTML files copied successfully!');

