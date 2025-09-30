# Mood Toggle Challenge

A Flutter app that demonstrates state management using the Provider package. This app allows users to toggle between different moods and tracks mood statistics.

## Features

- **Mood Selection**: Choose between Happy (😊), Sad (😢), and Excited (🤩) moods
- **Random Mood**: Select a random mood with the dice button
- **Dynamic Background**: Background color changes based on the current mood
  - Happy → Yellow background
  - Sad → Blue background  
  - Excited → Orange background
- **Mood Counter**: Tracks how many times each mood has been selected
- **Mood History**: Shows the last 3 moods selected
- **Provider State Management**: Uses Provider package for efficient state management

## Technical Implementation

### State Management
- Uses `ChangeNotifier` pattern with Provider package
- `MoodModel` class manages all app state
- Proper separation of concerns between UI and business logic

### Key Components
- **MoodModel**: Main state management class extending `ChangeNotifier`
- **MoodDisplay**: Shows current mood emoji in a styled container
- **MoodButtons**: Row of buttons for mood selection including random option
- **MoodCounter**: Displays selection count for each mood type
- **MoodHistory**: Shows chronological list of recent mood changes

### Best Practices Followed
- ✅ Always call `notifyListeners()` after state changes
- ✅ Use `listen: false` in button press handlers
- ✅ Use `Consumer` widgets for efficient rebuilds
- ✅ Immutable getters for state access
- ✅ Clean separation of UI and state management

## Project Structure

```
lib/
  main.dart - Complete app implementation with all components
pubspec.yaml - Dependencies including provider: ^6.0.5
```

## Dependencies

- `flutter`: SDK
- `provider: ^6.0.5`: State management
- `flutter_lints: ^5.0.0`: Linting rules

## Getting Started

1. Ensure Flutter is installed
2. Clone this repository
3. Run `flutter pub get` to install dependencies
4. Run `flutter run` to launch the app

## Usage

1. **Select Moods**: Tap Happy, Sad, or Excited buttons to change your mood
2. **Random Selection**: Use the dice button for a surprise mood
3. **Track Progress**: Watch the mood counter increment and history update
4. **Visual Feedback**: Observe the background color change with your mood

This project demonstrates proper Flutter state management patterns and provides a foundation for more complex stateful applications.
