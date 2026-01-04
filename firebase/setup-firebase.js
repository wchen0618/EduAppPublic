const fs = require('fs');
const path = require('path');
const readline = require('readline');

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout
});

console.log('🔥 Firebase App Distribution Setup\n');
console.log('This script will help you configure Firebase for your iOS app.\n');

const questions = [
    {
        key: 'projectId',
        question: 'Enter your Firebase Project ID: ',
        required: true
    },
    {
        key: 'bundleId',
        question: 'Enter your iOS Bundle ID (e.g., com.yourcompany.educationapp): ',
        required: true
    },
    {
        key: 'appId',
        question: 'Enter your Firebase App ID (from Firebase Console > App Distribution): ',
        required: false
    }
];

const answers = {};

function askQuestion(index) {
    if (index >= questions.length) {
        generateConfig();
        return;
    }

    const q = questions[index];
    rl.question(q.question, (answer) => {
        if (q.required && !answer.trim()) {
            console.log('⚠️  This field is required!\n');
            askQuestion(index);
            return;
        }
        answers[q.key] = answer.trim();
        askQuestion(index + 1);
    });
}

function generateConfig() {
    console.log('\n📝 Generating configuration files...\n');

    // Create firebase-config.json
    const config = {
        projectId: answers.projectId,
        bundleId: answers.bundleId,
        appId: answers.appId || 'YOUR_APP_ID',
        timestamp: new Date().toISOString()
    };

    const configPath = path.join(__dirname, 'firebase-config.json');
    fs.writeFileSync(configPath, JSON.stringify(config, null, 2));
    console.log('✓ Created firebase-config.json');

    // Update upload script with App ID if provided
    if (answers.appId) {
        const uploadScriptPath = path.join(__dirname, 'upload-to-firebase.ps1');
        let scriptContent = fs.readFileSync(uploadScriptPath, 'utf8');
        scriptContent = scriptContent.replace(/YOUR_APP_ID/g, answers.appId);
        fs.writeFileSync(uploadScriptPath, scriptContent);
        console.log('✓ Updated upload-to-firebase.ps1 with App ID');
    }

    console.log('\n✅ Setup complete!\n');
    console.log('Next steps:');
    console.log('1. Download GoogleService-Info.plist from Firebase Console');
    console.log('2. Add it to your Xcode project');
    console.log('3. Build your IPA file');
    console.log('4. Upload using: .\\upload-to-firebase.ps1\n');

    rl.close();
}

// Start asking questions
askQuestion(0);

