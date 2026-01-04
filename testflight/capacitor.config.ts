import { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  appId: 'com.educationapp.testflight',
  appName: 'Education App',
  webDir: '../',
  server: {
    iosScheme: 'https'
  },
  ios: {
    contentInset: 'automatic'
  }
};

export default config;

