# Flutter Sign In App

A beautiful and modern Flutter sign-in application with a clean UI design, form validation, and responsive layout.

## Features

- 🎨 Modern and clean UI design
- 📱 Responsive layout for mobile, tablet, and desktop
- ✅ Form validation for email and password
- 🔐 Password visibility toggle
- 🌐 Social sign-in buttons (Google, Facebook, Twitter)
- 🎯 Smooth animations and transitions
- 📋 Custom reusable widgets
- 🎭 Material Design 3 components
- 🔄 Loading states and error handling

## Screenshots

The app recreates the exact design from the provided mockup with:
- Clean white card layout with rounded corners
- Blue color scheme matching the design
- Proper typography and spacing
- Social sign-in buttons with brand colors
- Responsive design for different screen sizes

## Getting Started

### Prerequisites

- Flutter SDK (>=3.13.0)
- Dart SDK (>=3.1.0)
- Android Studio or VS Code with Flutter extension
- Android/iOS simulator or physical device

### Installation

1. **Clone the repository or extract the project files**
   ```bash
   cd your_project_directory
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Dependencies

The app uses the following packages:

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.6
  font_awesome_flutter: ^10.6.0  # For social media icons
  google_fonts: ^6.1.0           # For custom fonts
  provider: ^6.1.1               # State management
  http: ^1.1.0                   # Networking
  shared_preferences: ^2.2.2     # Local storage
  email_validator: ^2.1.17       # Email validation

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── screens/
│   ├── signin_screen.dart    # Main sign-in screen
│   ├── signup_screen.dart    # Sign-up screen
│   └── home_screen.dart      # Home screen after login
├── widgets/
│   ├── custom_text_field.dart      # Custom input field
│   ├── custom_button.dart          # Custom button widget
│   └── social_sign_in_button.dart  # Social media buttons
└── utils/
    ├── app_colors.dart       # Color constants
    ├── app_constants.dart    # App constants and responsive helpers
    └── validators.dart       # Form validation utilities
```

## Features Implemented

### 🎨 UI/UX Design
- Exact recreation of the provided mockup
- Clean white card layout with subtle shadows
- Blue color scheme (#4285F4)
- Rounded corners and proper spacing
- Modern typography using Google Fonts

### 📱 Responsive Design
- Mobile-first approach
- Adaptive layouts for tablet and desktop
- Responsive padding and constraints
- Optimized for different screen sizes

### ✅ Form Validation
- Email format validation
- Password strength requirements
- Real-time validation feedback
- Error messages with proper styling

### 🔐 Security Features
- Password visibility toggle
- Secure text input handling
- Input sanitization
- Form state management

### 🌐 Social Integration Ready
- Google, Facebook, Twitter buttons
- Brand-accurate colors and icons
- Scalable icon implementation
- Easy integration with actual SDKs

### 🎯 User Experience
- Smooth loading states
- Interactive feedback
- Proper keyboard handling
- Accessibility support

## How to Customize

### Colors
Edit `lib/utils/app_colors.dart` to change the color scheme:
```dart
static const Color primaryBlue = Color(0xFF4285F4);
static const Color lightBackground = Color(0xFFF5F7FA);
// Add more custom colors
```

### Validation Rules
Modify `lib/utils/validators.dart` to adjust validation:
```dart
static String? validatePassword(String? value) {
  // Customize password requirements
}
```

### Responsive Breakpoints
Update `lib/utils/app_constants.dart` for different screen sizes:
```dart
static const double mobileBreakpoint = 600;
static const double tabletBreakpoint = 1024;
```

## Integration Guide

### Adding Real Authentication
1. Replace mock functions in `signin_screen.dart`
2. Integrate with Firebase Auth or your API
3. Add proper error handling
4. Implement token storage

### Social Sign-In Integration
1. Add respective SDKs to `pubspec.yaml`
2. Configure platform-specific settings
3. Replace placeholder functions with actual implementations

## Performance Optimizations

- **Widget Optimization**: Custom widgets are stateless where possible
- **Memory Management**: Proper disposal of controllers
- **Build Optimization**: Efficient widget rebuilding
- **Asset Management**: Optimized icon usage with FontAwesome

## Testing

Run the tests:
```bash
flutter test
```

## Platform Support

- ✅ Android
- ✅ iOS
- ✅ Web (responsive)
- ✅ Windows (desktop)
- ✅ macOS (desktop)
- ✅ Linux (desktop)

## Contributing

1. Fork the project
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Open a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

If you encounter any issues or have questions:
1. Check the Flutter documentation
2. Review the code comments
3. Test on different devices
4. Verify dependencies are up to date

---

**Built with ❤️ using Flutter**