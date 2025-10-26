# Career Compass Flutter

A modern career guidance application built with Flutter 3.32+ using the latest best practices, Material Design 3, and responsive design principles.

## 🚀 Features

- **Material Design 3** - Modern, accessible UI with dynamic color schemes
- **Responsive Design** - Adaptive layouts for mobile, tablet, and desktop
- **State Management** - Riverpod for type-safe, reactive state management
- **Navigation** - GoRouter for declarative, type-safe routing
- **Local Storage** - Hive for efficient data persistence
- **Charts & Visualization** - FL Chart for beautiful data representation
- **Animations** - Flutter Animate for smooth transitions
- **VS Code Optimized** - Complete workspace configuration

## 📱 Screens

- **Dashboard** - Progress overview and quick actions
- **Career Assessment** - Discover strengths and interests
- **Career Explorer** - Explore career opportunities
- **Learning Roadmap** - Plan your learning journey
- **Skills Development** - Enhance professional skills
- **Resources** - Access career materials
- **Profile** - Manage your career profile

## 🛠 Tech Stack

### Core Framework
- **Flutter 3.32+** - Latest stable version with hot reload on web
- **Dart 3.2+** - Modern language features and null safety

### State Management & Architecture
- **Riverpod 2.6+** - Reactive state management
- **GoRouter 14.6+** - Declarative navigation
- **Equatable** - Value equality for models

### UI & Design
- **Material Design 3** - Latest design system
- **Inter Font Family** - Modern typography
- **FL Chart** - Data visualization
- **Flutter Animate** - Smooth animations

### Data & Storage
- **Hive** - Fast, lightweight local database
- **Dio** - HTTP client for API calls
- **Shared Preferences** - Simple key-value storage

### Development Tools
- **Build Runner** - Code generation
- **Flutter Lints** - Code quality rules
- **Mockito** - Testing framework

## 🏗 Project Structure

```
lib/
├── core/                    # Core application logic
│   ├── models/             # Data models
│   ├── providers/          # Riverpod providers
│   ├── router/             # Navigation configuration
│   ├── theme/              # Material Design 3 theming
│   ├── constants/          # App constants
│   └── utils/              # Utility functions
├── features/               # Feature-based modules
│   ├── auth/               # Authentication
│   ├── dashboard/          # Main dashboard
│   ├── assessment/         # Career assessment
│   ├── explorer/           # Career exploration
│   ├── roadmap/            # Learning roadmap
│   ├── skills/             # Skills development
│   ├── resources/          # Career resources
│   └── profile/            # User profile
└── shared/                 # Shared components
    ├── widgets/            # Reusable widgets
    ├── services/           # Business logic services
    └── repositories/       # Data access layer
```

## 🚀 Getting Started

### Prerequisites

- **Flutter 3.32+** - [Install Flutter](https://docs.flutter.dev/get-started/install)
- **Dart 3.2+** - Included with Flutter
- **VS Code** - [Download VS Code](https://code.visualstudio.com/)
- **Git** - [Install Git](https://git-scm.com/)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd career_compass_flutter
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run code generation** (if needed)
   ```bash
   dart run build_runner build
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### VS Code Setup

1. **Install recommended extensions**
   - Open VS Code in the project directory
   - Press `Ctrl+Shift+P` (or `Cmd+Shift+P` on Mac)
   - Type "Extensions: Show Recommended Extensions"
   - Install all recommended extensions

2. **Configure Flutter SDK**
   - Press `Ctrl+Shift+P` (or `Cmd+Shift+P` on Mac)
   - Type "Flutter: Change SDK"
   - Select your Flutter SDK path

3. **Start debugging**
   - Press `F5` or go to Run and Debug panel
   - Select "Flutter (Debug)" configuration
   - Click the play button

## 🎯 Development Workflow

### Running the App

```bash
# Debug mode (development)
flutter run

# Profile mode (performance testing)
flutter run --profile

# Release mode (production)
flutter run --release

# Web development
flutter run -d web-server --web-port 3000
```

### Code Quality

```bash
# Analyze code
flutter analyze

# Format code
dart format lib/ test/

# Run tests
flutter test

# Run tests with coverage
flutter test --coverage
```

### Building for Production

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS (on macOS)
flutter build ios --release

# Web
flutter build web --release

# Desktop (Windows)
flutter build windows --release

# Desktop (macOS)
flutter build macos --release

# Desktop (Linux)
flutter build linux --release
```

## 🎨 Material Design 3 Features

### Color System
- **Dynamic color schemes** generated from seed colors
- **Automatic light/dark theme** support
- **Accessibility compliant** contrast ratios
- **Surface tint elevation** for modern depth

### Typography
- **Inter font family** for modern readability
- **Material 3 text scales** with proper line heights
- **Responsive text sizing** across devices

### Components
- **NavigationBar** - Modern bottom navigation with pill indicators
- **NavigationDrawer** - Adaptive side navigation
- **Cards** - Elevated surfaces with proper shadows
- **Buttons** - Filled, outlined, and text variants
- **Input fields** - Rounded, accessible form controls

## 📱 Responsive Design

### Breakpoints
- **Compact (0-599dp)** - Mobile phones
- **Medium (600-839dp)** - Tablets, foldables
- **Expanded (840dp+)** - Tablets, desktops

### Adaptive Layouts
- **Mobile** - Single column, bottom navigation
- **Tablet** - Two column, side navigation option
- **Desktop** - Multi-column, persistent navigation

### Best Practices
- **Touch-first design** with mouse/keyboard enhancements
- **Flexible layouts** using Expanded and Flexible widgets
- **MediaQuery and LayoutBuilder** for responsive decisions
- **State preservation** across orientation changes

## 🧪 Testing

### Unit Tests
```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/models/user_test.dart

# Run with coverage
flutter test --coverage
```

### Widget Tests
```bash
# Test specific widget
flutter test test/widgets/dashboard_test.dart
```

### Integration Tests
```bash
# Run integration tests
flutter test integration_test/
```

## 🔧 VS Code Tasks

Use `Ctrl+Shift+P` (or `Cmd+Shift+P` on Mac) and type "Tasks: Run Task" to access:

- **Flutter: Get Dependencies** - Install packages
- **Flutter: Clean** - Clean build artifacts
- **Flutter: Analyze** - Run static analysis
- **Flutter: Test** - Run all tests
- **Flutter: Build APK** - Build Android release
- **Flutter: Build Web** - Build web release
- **Flutter: Build Runner** - Generate code
- **Flutter: Format Code** - Format all Dart files
- **Flutter: Doctor** - Check Flutter installation

## 🐛 Debugging

### VS Code Debug Configurations

- **Flutter (Debug)** - Standard debug mode
- **Flutter (Profile)** - Performance profiling
- **Flutter (Release)** - Release mode testing
- **Flutter Web (Debug)** - Web development
- **Flutter Test (Debug)** - Test debugging

### Hot Reload & Hot Restart

- **Hot Reload** - `r` in terminal or `Ctrl+F5` in VS Code
- **Hot Restart** - `R` in terminal or `Ctrl+Shift+F5` in VS Code
- **Hot Reload on Save** - Enabled by default in VS Code

## 📚 Learning Resources

### Official Documentation
- [Flutter Documentation](https://docs.flutter.dev/)
- [Material Design 3](https://m3.material.io/)
- [Riverpod Documentation](https://riverpod.dev/)
- [GoRouter Documentation](https://pub.dev/packages/go_router)

### Best Practices
- [Flutter Architecture Recommendations](https://docs.flutter.dev/app-architecture/recommendations)
- [Material 3 Migration Guide](https://docs.flutter.dev/release/breaking-changes/material-3-migration)
- [Responsive Design Best Practices](https://docs.flutter.dev/ui/adaptive-responsive/best-practices)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Material Design team for the design system
- Riverpod team for excellent state management
- The Flutter community for continuous inspiration

---

**Built with ❤️ using Flutter 3.32+ and Material Design 3**

