# Weight Loss Tracker iOS App

A comprehensive iOS app built with SwiftUI to track your weight loss journey with features for logging food, tracking weight, and monitoring emotions.

## Features

### 🔐 Authentication
- User login and signup system
- Simple credential validation
- Persistent user session

### 🍽️ Food Logging
- Log food items with calorie counts
- Track macronutrients (protein, carbs, fats)
- Add food logs with timestamps
- Record emotions while eating
- Add notes to each food entry
- View daily calorie totals

### ⚖️ Weight Tracking
- Log weight entries with date and time
- Support for kg and lb units
- Record emotions and notes with each weight log
- View latest weight
- Sorting by date

### 📊 Progress Tracking
- View weight loss progress
- Calculate total weight lost
- Track average daily calories
- Visual weight history chart
- Statistics dashboard

### 🏠 Dashboard
- Quick overview of today's progress
- Display current weight
- Show total calories consumed
- Recent food logs at a glance

### ⚙️ Settings
- User profile information
- View data statistics
- Logout functionality
- App version info

### 😊 Emotion Tracking
- Record emotions with both food and weight logs
- Available emotions: Happy, Neutral, Sad, Stressed, Excited, Tired
- Track correlations between emotions and eating/weight

## Project Structure

```
WeightLossTracker/
├── WeightLossTrackerApp.swift      # App entry point
├── Managers/
│   ├── AuthManager.swift           # Authentication logic
│   └── DataManager.swift           # Data persistence logic
├── Models/
│   ├── User.swift                  # User model
│   ├── FoodLog.swift               # Food log model
│   ├── WeightLog.swift             # Weight log model
│   └── Emotion.swift               # Emotion enum
└── Views/
    ├── ContentView.swift           # Main tab view
    ├── LoginView.swift             # Authentication UI
    ├── HomeView.swift              # Dashboard view
    ├── FoodLoggingView.swift       # Food tracking UI
    ├── WeightTrackingView.swift    # Weight tracking UI
    ├── ProgressView.swift          # Progress/statistics view
    └── SettingsView.swift          # Settings view
```

## Technology Stack

- **Framework**: SwiftUI
- **Language**: Swift 5.9+
- **Data Persistence**: UserDefaults
- **Target**: iOS 16.0+

## Getting Started

### Prerequisites
- Xcode 15.0 or later
- iOS 16.0 device or simulator
- macOS 13.0 or later

### Installation & Running

1. Open the project in Xcode
2. Select your target device or simulator
3. Press ⌘R to build and run

Or from command line:
```bash
xcodebuild -scheme WeightLossTracker -destination 'platform=iOS Simulator,name=iPhone 15' -configuration Release
```

## Usage

### First Time Setup
1. Launch the app
2. Tap "Don't have an account? Sign Up"
3. Create your account with username and password (6+ characters)
4. Log in with your credentials

### Logging Food
1. Go to the "Food" tab or tap "Log Food" on home screen
2. Enter food name and calories
3. Optionally add macros (protein, carbs, fat)
4. Select time and your emotion
5. Add any notes
6. Tap "Save Food Log"

### Logging Weight
1. Go to the "Weight" tab or tap "Log Weight" on home screen
2. Enter your weight and select unit (kg/lb)
3. Select time and emotion
4. Add optional notes
5. Tap "Save Weight Log"

### Viewing Progress
1. Tap "Progress" tab
2. View weight loss statistics
3. Check calorie averages
4. See weight history chart

## Data Storage

All data is stored locally on the device using `UserDefaults`. No data is sent to external servers.

### Stored Data:
- User credentials
- Food logs with complete nutrition info
- Weight logs with timestamps
- Emotion records
- Notes and observations

## Future Improvements

- [ ] Cloud sync with iCloud
- [ ] Charts and graphs for trends
- [ ] Goal setting and tracking
- [ ] Food database for quick logging
- [ ] Notifications and reminders
- [ ] Export data to CSV
- [ ] Dark mode support
- [ ] Recipe integration
- [ ] Social sharing features
- [ ] Apple HealthKit integration

## Privacy

This app stores all data locally on your device. No personal information is collected, stored, or transmitted to external servers.

## Support

For bugs, feature requests, or questions, please create an issue in the repository.

## License

This project is open source and available under the MIT License.

---

**Happy tracking! Your health journey starts here! 💪**
