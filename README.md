# LeetLock

An iOS app that blocks social media apps until you solve a LeetCode problem.

## Features

- **Difficulty Selection**: Choose between Easy, Medium, or Hard problems
- **Built-in Problems**: Sample LeetCode problems included
- **Code Editor**: Write and test your solutions directly in the app
- **App Blocking**: Uses Screen Time API to block social media apps
- **Clean UI**: Modern SwiftUI interface

## Requirements

- iOS 16.0+
- Xcode 15.0+
- Swift 5.9+

## Setup

1. Open the project in Xcode
2. Select your development team in Signing & Capabilities
3. Enable the Family Controls capability
4. Build and run on a physical device (Screen Time API doesn't work in simulator)

## How to Use

1. **Grant Permissions**: When you first open the app, grant Screen Time permissions
2. **Choose Difficulty**: Select Easy, Medium, or Hard
3. **Solve Problem**: Read the problem description and write your solution
4. **Submit**: Click "Submit Solution" to validate your code
5. **Unlock**: If your solution passes, social media apps are unlocked!

## Project Structure

```
LeetLock/
├── LeetLockApp.swift              # App entry point
├── Models/
│   └── Problem.swift              # Problem model and sample data
├── Managers/
│   ├── ProblemManager.swift       # Problem selection and validation
│   └── AppBlockerManager.swift    # Screen Time API integration
├── Views/
│   ├── ContentView.swift          # Main view with routing
│   └── ProblemSolvingView.swift   # Problem display and code editor
├── Info.plist                     # App configuration
└── LeetLock.entitlements          # App capabilities
```

## Screen Time API Setup

The app uses Apple's Screen Time API to block apps:

1. **FamilyControls**: Requires authorization to manage screen time
2. **ManagedSettings**: Used to apply app restrictions
3. **DeviceActivity**: Monitor and respond to app usage

### Important Notes

- Screen Time features only work on **physical devices**
- Users must grant Family Controls authorization
- Apps are blocked by category (Social Networking) by default
- You can customize which apps to block using FamilyActivityPicker

## Customization

### Adding More Problems

Edit `Models/Problem.swift` and add problems to the `sampleProblems` array:

```swift
Problem(
    id: 42,
    title: "Your Problem",
    difficulty: .medium,
    description: "Problem description...",
    examples: [...],
    constraints: [...],
    testCases: [...],
    functionSignature: "func yourFunction() -> ReturnType {\n    // Your code here\n}"
)
```

### Changing Blocked Apps

Edit `Managers/AppBlockerManager.swift` to customize app blocking:

```swift
// Block specific categories
store.shield.applicationCategories = .specific([.socialNetworking, .games], during: nil)

// Or use FamilyActivityPicker to let users choose
```

### Solution Validation

The current implementation uses basic validation. For production:

1. Integrate with a code execution service (e.g., Judge0, Piston)
2. Run test cases against user solutions
3. Provide detailed feedback on failures

## Future Enhancements

- [ ] Integration with real LeetCode API
- [ ] Code execution engine for test validation
- [ ] User statistics and streaks
- [ ] Daily challenges
- [ ] Customizable timer/cooldown
- [ ] Support for multiple programming languages
- [ ] Hints and solution explanations

## License

MIT License - Feel free to use and modify for your own purposes.

## Disclaimer

This app is for educational purposes. It uses Screen Time API which requires proper authorization and should be used responsibly.
