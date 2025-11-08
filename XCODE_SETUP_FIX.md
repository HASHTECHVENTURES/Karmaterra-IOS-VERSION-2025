# Xcode Setup Fix

## Issue
Xcode is located in your Downloads folder instead of Applications, which is causing the path error.

## Solution Options

### Option 1: Point to Xcode in Downloads (Quick Fix)

Run this command in Terminal:

```bash
sudo xcode-select --switch /Users/sujalpatel/Downloads/Xcode.app/Contents/Developer
```

You'll be prompted for your password. After running, verify it worked:

```bash
xcode-select -p
```

You should see: `/Users/sujalpatel/Downloads/Xcode.app/Contents/Developer`

### Option 2: Move Xcode to Applications (Recommended)

1. **Move Xcode to Applications:**
   ```bash
   sudo mv /Users/sujalpatel/Downloads/Xcode.app /Applications/Xcode.app
   ```
   (This may take a few minutes as Xcode is large)

2. **Set the developer directory:**
   ```bash
   sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
   ```

3. **Verify:**
   ```bash
   xcode-select -p
   ```

### Step 3: Accept Xcode License (Required)

After setting the path, you MUST open Xcode and accept the license agreement:

1. **Open Xcode:**
   ```bash
   open /Users/sujalpatel/Downloads/Xcode.app
   # or if you moved it:
   open /Applications/Xcode.app
   ```

2. **Accept the license agreement** when prompted

3. **Verify license is accepted:**
   ```bash
   sudo xcodebuild -license accept
   ```

### Step 4: Verify Everything Works

```bash
xcodebuild -version
```

You should see the Xcode version number (e.g., "Xcode 15.0" or similar).

## Complete Setup After Xcode is Configured

Once Xcode path is set and license is accepted:

1. **Install CocoaPods:**
   ```bash
   sudo gem install cocoapods
   ```

2. **Install iOS dependencies:**
   ```bash
   cd "/Users/sujalpatel/Documents/03. Clients/karmaterra ios app /ios/App"
   pod install
   cd ../../..
   ```

3. **Open in Xcode:**
   ```bash
   cd "/Users/sujalpatel/Documents/03. Clients/karmaterra ios app "
   npm run cap:open:ios
   ```

## Troubleshooting

### If you get "command line tools" error:
- Make sure you ran the `xcode-select --switch` command
- Make sure Xcode is actually installed (not just Command Line Tools)

### If you get license agreement error:
- Open Xcode.app manually
- Accept the license agreement
- Run `sudo xcodebuild -license accept`

### If pod install fails:
- Make sure CocoaPods is installed: `which pod`
- Try updating CocoaPods: `sudo gem update cocoapods`


