# LeetLock Setup Instructions

## Step 1: Open in Xcode

Since this project doesn't have a `.xcodeproj` file yet, you'll need to create one:

### Option A: Create Xcode Project from Scratch

1. Open Xcode
2. Select "Create a new Xcode project"
3. Choose "iOS" → "App"
4. Configure:
   - Product Name: `LeetLock`
   - Team: Select your development team
   - Organization Identifier: `com.yourname` (or your preference)
   - Interface: `SwiftUI`
   - Language: `Swift`
   - Leave other options unchecked
5. Save to: `/Users/fran/Desktop/CODINGPROJECTS/LeetLock`
6. Xcode will create project files - delete the default files and keep the ones already in this folder

### Option B: Use Swift Package Manager (Faster)

1. Open Terminal and navigate to the project:
   ```bash
   cd /Users/fran/Desktop/CODINGPROJECTS/LeetLock
   ```

2. Create an Xcode project from Package.swift:
   ```bash
   open Package.swift
   ```

3. In Xcode, go to File → New → Project
4. Follow the steps from Option A above

## Step 2: Configure Signing & Capabilities

1. In Xcode, select the project in the navigator
2. Select the "LeetLock" target
3. Go to "Signing & Capabilities" tab
4. Select your Team from the dropdown
5. Ensure Bundle Identifier is unique (e.g., `com.yourname.LeetLock`)

## Step 3: Add Family Controls Capability

1. Still in "Signing & Capabilities"
2. Click the "+ Capability" button
3. Search for and add "Family Controls"
4. This should automatically configure the entitlements file

## Step 4: Organize Files in Xcode

Make sure all files are properly added to the target:

1. In the Project Navigator, verify these files exist:
   - `LeetLockApp.swift`
   - `Models/Problem.swift`
   - `Managers/ProblemManager.swift`
   - `Managers/AppBlockerManager.swift`
   - `Views/ContentView.swift`
   - `Views/ProblemSolvingView.swift`
   - `Assets.xcassets`
   - `Info.plist`
   - `LeetLock.entitlements`

2. If any files are missing, drag them from Finder into the Project Navigator

## Step 5: Build Settings

Ensure these settings in Build Settings:

- **iOS Deployment Target**: 16.0 or higher
- **Swift Language Version**: Swift 5

## Step 6: Build and Run

1. Select a physical iOS device (Screen Time API doesn't work in Simulator)
2. Click the Play button or press `Cmd + R`
3. Xcode may prompt you to enable Developer Mode on your device - follow the instructions
4. The app should build and launch on your device

## Step 7: Grant Permissions

When the app launches:

1. Tap "Grant Screen Time Permissions"
2. Authenticate with Face ID/Touch ID/Passcode
3. Grant Family Controls permission

## Troubleshooting

### "No such module 'FamilyControls'" Error

- Make sure you're building for iOS 16.0+
- Verify Family Controls capability is added
- Clean build folder (Shift + Cmd + K) and rebuild

### "Signing for LeetLock requires a development team"

- Go to Signing & Capabilities
- Select your Apple ID team
- If you don't have one, add your Apple ID in Xcode → Preferences → Accounts

### Screen Time API Not Working

- Screen Time features ONLY work on physical devices
- Ensure you're not using the iOS Simulator
- Make sure iOS version is 16.0 or higher

### Build Errors

If you get build errors:

1. Clean build folder: `Shift + Cmd + K`
2. Delete derived data: `Shift + Cmd + Option + K`
3. Restart Xcode
4. Make sure all files have target membership checked

## Alternative: Quick Start Script

Create a script to generate the Xcode project (requires `xcodegen` tool):

```bash
# Install xcodegen if you don't have it
brew install xcodegen

# Create project.yml (configuration file)
# Then run:
xcodegen generate
open LeetLock.xcodeproj
```

## Next Steps

Once the app is running:

1. Grant permissions
2. Choose a difficulty level (Easy/Medium/Hard)
3. Solve the problem
4. Submit your solution
5. Social media apps will unlock upon success!

## Adding More Problems

Edit `Models/Problem.swift` to add more LeetCode problems to the `sampleProblems` array.

## Customizing Blocked Apps

Edit `Managers/AppBlockerManager.swift` to customize which app categories to block.

## Notes

- This app is for educational/personal use
- Screen Time permissions are sensitive - use responsibly
- Test thoroughly before relying on it for actual app blocking
- Consider adding real code execution for production use
