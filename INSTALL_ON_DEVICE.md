# Install App on iPhone - Quick Guide

## Current Status
Your iPhone is connected but showing as "busy" or "waiting to reconnect". Follow these steps:

## Steps to Install on Your iPhone

### Step 1: Unlock Your iPhone
- Make sure your iPhone is **unlocked** and on the home screen
- Keep it unlocked during the installation process

### Step 2: Trust This Computer (if first time)
If this is the first time connecting:
1. On your iPhone, you should see a popup: **"Trust This Computer?"**
2. Tap **"Trust"**
3. Enter your iPhone passcode if prompted

### Step 3: Enable Developer Mode (if needed)
1. Go to **Settings** → **Privacy & Security** → **Developer Mode**
2. Turn on **Developer Mode**
3. Restart your iPhone if prompted

### Step 4: In Xcode (now open)
1. **Select your iPhone** from the device dropdown (top toolbar, next to the Play button)
   - It should show: "iPhone" or your device name
   
2. **Configure Signing:**
   - Click the **"App"** project in the left sidebar
   - Select the **"App"** target
   - Go to **"Signing & Capabilities"** tab
   - Check **"Automatically manage signing"**
   - Select your **Team** (your Apple ID)
     - If you don't have a team, click "Add Account" and sign in with your Apple ID

3. **Build and Run:**
   - Click the **Play button (▶️)** or press **Cmd + R**
   - Xcode will build and install the app on your iPhone

### Step 5: Trust Developer on iPhone (first time only)
When the app is installed:
1. On your iPhone, go to **Settings** → **General** → **VPN & Device Management**
2. Tap on your developer certificate
3. Tap **"Trust [Your Name]"**
4. Confirm by tapping **"Trust"**

### Step 6: Launch the App
- The app should now appear on your iPhone home screen
- Tap to open it

## Troubleshooting

### "Device is busy" Error
- Unlock your iPhone
- Disconnect and reconnect the USB cable
- Make sure no other apps are using the device (iTunes, Finder, etc.)

### "No signing certificate" Error
- In Xcode, go to **Preferences** → **Accounts**
- Add your Apple ID
- Select your team in Signing & Capabilities

### "Device not found" Error
- Make sure USB cable is properly connected
- Try a different USB port
- Restart Xcode

### App Installs But Won't Open
- Go to Settings → General → VPN & Device Management
- Trust the developer certificate

## Alternative: Install via Command Line

Once Xcode is properly configured, you can also use:

```bash
cd "/Users/sujalpatel/Documents/03. Clients/karmaterra ios app "
npm run cap:run:ios
```

This will build and install automatically on your connected device.

---

**Note:** The first time you install, you need to:
1. Trust the computer on your iPhone
2. Enable Developer Mode
3. Trust the developer certificate in Settings

After that, future installs will be automatic!


