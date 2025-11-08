# iOS Setup Guide for KarmaTerra

## ✅ Completed Steps

1. ✅ iOS platform added to Capacitor
2. ✅ Web app built and synced to iOS
3. ✅ iOS permissions configured (Camera, Photo Library)
4. ✅ Bundle identifier set: `com.hashtechventures.karmaterra`

## 🔧 Required Setup Steps

### Step 1: Configure Xcode Command Line Tools

The system needs to point to Xcode.app instead of just CommandLineTools. Run this command in Terminal:

```bash
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
```

You'll be prompted for your password. After running this, verify it worked:

```bash
xcode-select -p
```

You should see: `/Applications/Xcode.app/Contents/Developer`

### Step 2: Install CocoaPods

CocoaPods is required to manage iOS dependencies. Install it using:

```bash
sudo gem install cocoapods
```

**Note:** If you get permission errors, you might need to install CocoaPods using Homebrew instead:

```bash
brew install cocoapods
```

### Step 3: Install iOS Dependencies

Navigate to the iOS App directory and install pods:

```bash
cd ios/App
pod install
cd ../..
```

This will install all Capacitor plugins and dependencies.

### Step 4: Open in Xcode

Once CocoaPods is installed, open the project in Xcode:

```bash
npm run cap:open:ios
```

Or manually:
```bash
open ios/App/App.xcworkspace
```

**Important:** Always open the `.xcworkspace` file, NOT the `.xcodeproj` file when using CocoaPods.

## 📱 Xcode Configuration

### 1. Signing & Capabilities

1. In Xcode, select the **App** project in the left sidebar
2. Select the **App** target
3. Go to **Signing & Capabilities** tab
4. Select your **Team** (you'll need an Apple Developer account)
5. Xcode will automatically manage the provisioning profile

### 2. Bundle Identifier

The bundle identifier is already set to: `com.hashtechventures.karmaterra`

If you need to change it:
- Select the **App** target
- Go to **General** tab
- Update **Bundle Identifier**

### 3. Deployment Target

The minimum iOS version is set to **iOS 14.0** (configured in Podfile).

To change it:
- Select the **App** target
- Go to **General** tab
- Update **iOS Deployment Target**

### 4. App Icons

To set app icons:
1. In Xcode, navigate to `App/Assets.xcassets/AppIcon.appiconset`
2. Drag and drop your app icon images into the appropriate slots
3. Required sizes:
   - 20x20pt (@2x, @3x)
   - 29x29pt (@2x, @3x)
   - 40x40pt (@2x, @3x)
   - 60x60pt (@2x, @3x)
   - 1024x1024pt (App Store)

### 5. Launch Screen

The launch screen is configured via `LaunchScreen.storyboard`. You can customize it in Xcode.

## 🚀 Running the App

### On iOS Simulator

1. Open Xcode
2. Select a simulator from the device dropdown (top toolbar)
3. Click the **Play** button (▶️) or press `Cmd + R`

### On Physical Device

1. Connect your iPhone/iPad via USB
2. In Xcode, select your device from the device dropdown
3. You may need to:
   - Trust your Mac on the device
   - Register the device in your Apple Developer account
   - Select your development team in Signing & Capabilities
4. Click the **Play** button (▶️) or press `Cmd + R`

### Using NPM Scripts

```bash
# Build, sync, and run on iOS
npm run cap:run:ios

# Or just open in Xcode
npm run cap:open:ios
```

## 🔄 Development Workflow

### Making Changes

1. **Edit your React code** in `src/`
2. **Build the web app:**
   ```bash
   npm run build
   ```
3. **Sync with iOS:**
   ```bash
   npx cap sync ios
   ```
4. **In Xcode**, click **Run** again to see changes

### Quick Sync Script

```bash
npm run cap:sync
```

This builds and syncs in one command.

## 📋 Permissions Configured

The following permissions are already configured in `Info.plist`:

- ✅ **Camera** (`NSCameraUsageDescription`) - For skin/hair photo capture
- ✅ **Photo Library** (`NSPhotoLibraryUsageDescription`) - For selecting existing photos
- ✅ **Photo Library Add** (`NSPhotoLibraryAddUsageDescription`) - For saving photos

## 🎨 App Configuration

### App Name
- Display Name: **KarmaTerra**
- Bundle ID: `com.hashtechventures.karmaterra`

### Capacitor Config
Located in `capacitor.config.ts`:
- iOS scheme: `https`
- Content inset: `always` (for safe areas)
- Scroll enabled: `true`

## 🐛 Troubleshooting

### CocoaPods Issues

**Error: "pod: command not found"**
```bash
sudo gem install cocoapods
# or
brew install cocoapods
```

**Error: "CocoaPods not installed"**
```bash
cd ios/App
pod install
```

**Error: "No Podfile found"**
- Make sure you're in the `ios/App` directory
- Run `npx cap sync ios` from the project root first

### Xcode Issues

**Error: "xcodebuild requires Xcode"**
```bash
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
```

**Error: "No signing certificate found"**
- Go to Xcode → Preferences → Accounts
- Add your Apple ID
- Select your team in Signing & Capabilities

**Error: "Unable to install app"**
- Check device is registered in your Apple Developer account
- Trust the developer certificate on your device: Settings → General → Device Management

### Build Issues

**Error: "Module not found"**
```bash
cd ios/App
pod install
cd ../..
npx cap sync ios
```

**Error: "Build failed"**
- Clean build folder: Product → Clean Build Folder (Shift + Cmd + K)
- Delete DerivedData: Xcode → Preferences → Locations → DerivedData → Delete

## 📦 Building for Distribution

### Archive for App Store

1. In Xcode, select **Any iOS Device** from device dropdown
2. Product → Archive
3. Once archived, click **Distribute App**
4. Follow the App Store Connect wizard

### Export for Ad Hoc/Enterprise

1. Product → Archive
2. Distribute App → Ad Hoc or Enterprise
3. Select your provisioning profile
4. Export the `.ipa` file

## 🔗 Useful Commands

```bash
# Build web app
npm run build

# Sync with iOS
npx cap sync ios

# Open in Xcode
npm run cap:open:ios

# Run on iOS (build + sync + open)
npm run cap:run:ios

# Check Capacitor version
npx cap --version

# List installed plugins
npx cap ls
```

## 📚 Additional Resources

- [Capacitor iOS Documentation](https://capacitorjs.com/docs/ios)
- [Xcode Documentation](https://developer.apple.com/documentation/xcode)
- [Apple Developer Portal](https://developer.apple.com/)

## ✅ Next Steps

1. Complete Step 1-3 above (Xcode path, CocoaPods, pod install)
2. Open the project in Xcode
3. Configure signing with your Apple Developer account
4. Run on simulator or device
5. Test camera and photo library functionality
6. Customize app icons and launch screen
7. Build for distribution when ready

---

**Built with ❤️ for KarmaTerra by HashTech Ventures**


