#!/bin/bash

# iOS Setup Script for KarmaTerra
# This script helps complete the iOS setup process

echo "🚀 KarmaTerra iOS Setup Script"
echo "================================"
echo ""

# Check if Xcode is installed
if ! command -v xcodebuild &> /dev/null; then
    echo "❌ Xcode is not installed or not in PATH"
    echo "Please install Xcode from the Mac App Store"
    exit 1
fi

echo "✅ Xcode found"

# Check Xcode path
XCODE_PATH=$(xcode-select -p)
echo "📍 Current Xcode path: $XCODE_PATH"

if [[ "$XCODE_PATH" != *"Xcode.app"* ]]; then
    echo ""
    echo "⚠️  Xcode path needs to be updated"
    echo "Run this command (requires sudo password):"
    echo "   sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer"
    echo ""
    read -p "Do you want to run this now? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
        echo "✅ Xcode path updated"
    else
        echo "⚠️  Please update Xcode path manually before continuing"
    fi
else
    echo "✅ Xcode path is correct"
fi

# Check if CocoaPods is installed
if ! command -v pod &> /dev/null; then
    echo ""
    echo "⚠️  CocoaPods is not installed"
    echo "Installing CocoaPods..."
    
    # Try with gem first
    if sudo gem install cocoapods; then
        echo "✅ CocoaPods installed via gem"
    else
        echo "⚠️  Gem install failed. Trying Homebrew..."
        if command -v brew &> /dev/null; then
            brew install cocoapods
            echo "✅ CocoaPods installed via Homebrew"
        else
            echo "❌ Could not install CocoaPods"
            echo "Please install manually:"
            echo "   sudo gem install cocoapods"
            echo "   or"
            echo "   brew install cocoapods"
            exit 1
        fi
    fi
else
    echo "✅ CocoaPods is installed"
    pod --version
fi

# Navigate to project root
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$SCRIPT_DIR"

# Build the web app
echo ""
echo "📦 Building web app..."
npm run build

if [ $? -ne 0 ]; then
    echo "❌ Build failed"
    exit 1
fi

echo "✅ Web app built successfully"

# Sync with iOS
echo ""
echo "🔄 Syncing with iOS platform..."
npx cap sync ios

if [ $? -ne 0 ]; then
    echo "⚠️  Sync completed with warnings (CocoaPods may need to be installed)"
fi

# Install pods
echo ""
echo "📱 Installing iOS dependencies..."
cd ios/App

if pod install; then
    echo "✅ CocoaPods dependencies installed"
else
    echo "❌ Pod install failed"
    echo "Please run manually: cd ios/App && pod install"
    exit 1
fi

cd "$SCRIPT_DIR"

echo ""
echo "✅ iOS setup complete!"
echo ""
echo "Next steps:"
echo "1. Open the project in Xcode:"
echo "   npm run cap:open:ios"
echo "   or"
echo "   open ios/App/App.xcworkspace"
echo ""
echo "2. In Xcode:"
echo "   - Select your development team in Signing & Capabilities"
echo "   - Choose a simulator or connect a device"
echo "   - Click Run (▶️) to build and run"
echo ""
echo "📚 See IOS_SETUP_GUIDE.md for detailed instructions"


