import type { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  appId: 'com.hashtechventures.karmaterra',
  appName: 'KarmaTerra',
  webDir: 'dist',
  server: {
    iosScheme: 'https',
    // Allow in-app navigation to trusted domains (product pages, CDN, APIs)
    allowNavigation: [
      // KarmaTerra site
      'karmaterra.in',
      '*.karmaterra.in',
      'www.karmaterra.in',
      // Supabase (api + storage buckets)
      'aagehceioskhyxvtolfz.supabase.co',
      'rputuujndhlocoitsbxn.supabase.co',
      '*.supabase.co',
      // CDNs and images
      'images.unsplash.com',
      '*.unsplash.com',
      'via.placeholder.com',
      // Social/external intents
      'chat.whatsapp.com',
      'wa.me'
    ]
  },
  ios: {
    // iOS-specific configurations
    contentInset: 'always',
    // Handle safe areas properly
    scrollEnabled: true,
    // Enable keyboard resize
    keyboardResize: 'body',
    // Handle safe area insets
    handleKeyboard: true
  },
  plugins: {
    SplashScreen: {
      launchShowDuration: 2000,
      backgroundColor: '#ffffff',
      showSpinner: true,
      spinnerColor: '#22c55e',
      iosSpinnerStyle: 'large',
      splashFullScreen: true,
      splashImmersive: false
    },
    StatusBar: {
      style: 'light',
      backgroundColor: '#22c55e',
      // Overlay webview for proper safe area handling
      overlay: true
    },
    Keyboard: {
      resize: 'body',
      style: 'dark',
      resizeOnFullScreen: true
    }
  }
};

export default config;
