# Flutter Framework Project

A comprehensive Flutter starter kit with clean architecture, state management, and pre-built UI components.

## Features

### Architecture
- **Clean Architecture**: Separation of concerns with data, domain, and presentation layers
- **Dependency Injection**: Using `get_it` and `injectable` for service location
- **State Management**: BLoC pattern with `flutter_bloc` and Provider for simple state
- **Routing**: Declarative routing with `go_router`

### Networking
- **Dio Client**: Configured with interceptors for auth, logging, and error handling
- **Token Refresh**: Automatic token refresh on 401 responses
- **Error Handling**: Comprehensive exception handling with user-friendly messages

### UI Components
- **Custom Buttons**: Primary, secondary, outlined, text, and danger buttons
- **Text Fields**: Email, password, phone, search, and multiline inputs
- **Cards**: Elevated, outlined, and filled card variants
- **Feedback**: Loading indicators, shimmer effects, empty states, and error states

### Theming
- **Material 3**: Full Material You support
- **Light/Dark Mode**: Automatic and manual theme switching
- **Responsive**: ScreenUtil for responsive design
- **Custom Colors**: Primary, secondary, accent, and semantic colors

### Utilities
- **Storage**: SharedPreferences helper for local data
- **Extensions**: Context, string, and other useful extensions
- **Validators**: Built-in form validation

## Project Structure

```
lib/
├── core/
│   ├── constants/        # App constants, colors, typography
│   ├── di/              # Dependency injection
│   ├── errors/          # Exceptions and failures
│   ├── extensions/      # Dart/Flutter extensions
│   ├── network/         # Dio client and interceptors
│   ├── routes/          # GoRouter configuration
│   ├── theme/           # App themes
│   └── utils/           # Utility classes
├── data/
│   ├── datasources/     # Remote and local data sources
│   ├── models/          # Data models
│   └── repositories/    # Repository implementations
├── domain/
│   ├── entities/        # Business entities
│   ├── repositories/    # Repository interfaces
│   └── usecases/        # Use cases
└── presentation/
    ├── bloc/            # BLoCs
    ├── providers/       # ChangeNotifiers
    ├── screens/         # UI screens
    └── widgets/         # Reusable widgets
```

## Getting Started

### Prerequisites
- Flutter SDK 3.0.0 or higher
- Dart SDK 3.0.0 or higher

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd flutter_framework_project
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run code generation:
```bash
dart run build_runner build --delete-conflicting-outputs
```

4. Run the app:
```bash
flutter run
```

## Configuration

### API Configuration
Update the base URL in `lib/core/constants/app_constants.dart`:
```dart
static const String baseUrl = 'https://your-api.com';
```

### Theme Configuration
Customize colors in `lib/core/constants/app_colors.dart`:
```dart
static const Color primary = Color(0xFF6366F1);
```

### Routing
Add new routes in `lib/core/routes/app_router.dart`:
```dart
GoRoute(
  path: '/new-route',
  builder: (context, state) => const NewScreen(),
),
```

## Dependencies

### State Management
- `flutter_bloc`: ^8.1.3
- `provider`: ^6.1.1
- `equatable`: ^2.0.5

### Navigation
- `go_router`: ^13.0.1

### Networking
- `dio`: ^5.4.0
- `connectivity_plus`: ^5.0.2

### Local Storage
- `shared_preferences`: ^2.2.2
- `hive`: ^2.2.3

### Dependency Injection
- `get_it`: ^7.6.4
- `injectable`: ^2.3.2

### UI
- `flutter_screenutil`: ^5.9.0
- `shimmer`: ^3.0.0
- `flutter_svg`: ^2.0.9
- `cached_network_image`: ^3.3.1
- `lottie`: ^3.0.0

### Utilities
- `logger`: ^2.0.2+1
- `dartz`: ^0.10.1
- `freezed_annotation`: ^2.4.1
- `json_annotation`: ^4.8.1

## Code Generation

Run the following command to generate code:
```bash
# Generate injectable, freezed, and json_serializable code
dart run build_runner build --delete-conflicting-outputs

# Watch for changes and auto-generate
dart run build_runner watch --delete-conflicting-outputs
```

## Testing

Run tests:
```bash
flutter test
```

## Building

### Android
```bash
flutter build apk --release
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- [Flutter](https://flutter.dev)
- [Material Design](https://material.io/design)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
