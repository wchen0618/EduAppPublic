const fs = require('fs');
const path = require('path');

// Copy HTML files from parent directory to iOS app bundle
const sourceDir = path.join(__dirname, '..');
// Support both local development and Codemagic build paths
const targetDir = process.env.CM_BUILD_DIR 
    ? path.join(process.env.CM_BUILD_DIR, 'ios', 'EducationApp', 'EducationApp')
    : path.join(__dirname, 'ios', 'EducationApp', 'EducationApp');

const htmlFiles = ['home.html', 'sports.html', 'tennis.html'];

// Create target directory if it doesn't exist
if (!fs.existsSync(targetDir)) {
    fs.mkdirSync(targetDir, { recursive: true });
    console.log(`✓ Created directory: ${targetDir}`);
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

console.log('\n✅ HTML files copied successfully!');

