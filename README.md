# Custom Button Library 🚀

A flexible, theme-aware Flutter button library that provides multiple button variants built on a shared button engine.

Build a consistent, scalable, and reusable button system with support for primary, outline, gradient, danger, and icon-only buttons. Customize individual buttons directly or configure application-wide defaults through Flutter's `ThemeExtension`.

## ✨ Features

- Primary, outline, gradient, and danger buttons
- Icon-only buttons: filled, outline, and gradient
- Loading and disabled states
- Leading and trailing icons
- Custom child content
- Theme-level and per-button customization
- Custom colors, text styles, dimensions, padding, radius, borders, shadows, and decorations
- Full-width button support
- Tooltip and semantic-label support
- Light and dark theme support through `ThemeExtension`
- Shared core implementation for consistent behavior

## 📦 Installation

Add the package to your Flutter project:

```bash
flutter pub add custom_button_library
```

Or add it manually to `pubspec.yaml`:

```yaml
dependencies:
  custom_button_library: ^1.0.0
```

Import the package:

```dart
import 'package:custom_button_library/custom_button_library.dart';
```

> Replace the version above with the latest version published on pub.dev.

## 🚀 Basic Usage

```dart
PrimaryButton(
  text: 'Save',
  onTap: () {
    // Handle tap.
  },
)
```

## 🧩 Button Variants

### Primary Button

```dart
PrimaryButton(
  text: 'Continue',
  onTap: () {},
)
```

### Outline Button

```dart
OutlineButton(
  text: 'Cancel',
  onTap: () {},
)
```

Customize its border and text colors:

```dart
OutlineButton(
  text: 'Custom Color',
  borderColor: Colors.orange,
  textColor: Colors.orange,
  onTap: () {},
)
```

### Gradient Button

```dart
GradientButton(
  text: 'Upgrade',
  gradient: const LinearGradient(
    colors: [Colors.purple, Colors.blue],
  ),
  onTap: () {},
)
```

### Danger Button

```dart
DangerButton(
  text: 'Delete',
  icon: const Icon(Icons.delete),
  onTap: () {},
)
```

## 🧿 Icon Buttons

### Filled Icon Button

```dart
IconOnlyButton(
  icon: const Icon(Icons.edit),
  onTap: () {},
)
```

### Outline Icon Button

```dart
OutlineIconButton(
  icon: const Icon(Icons.delete),
  borderColor: Colors.red,
  onTap: () {},
)
```

### Gradient Icon Button

```dart
GradientIconButton(
  icon: const Icon(Icons.add),
  gradient: const LinearGradient(
    colors: [Colors.green, Colors.blue],
  ),
  onTap: () {},
)
```

## 🎨 Theming

The package provides `CustomButtonTheme`, a Flutter `ThemeExtension`. Add it to `ThemeData.extensions` to configure shared button defaults across your application.

```dart
ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
  extensions: const [
    CustomButtonTheme(
      primaryColor: Colors.blue,
      primaryForegroundColor: Colors.white,
      dangerColor: Colors.red,
      dangerForegroundColor: Colors.white,
      outlineColor: Colors.blue,
      outlineForegroundColor: Colors.blue,
      gradientForegroundColor: Colors.white,
      height: 48,
      borderRadius: 12,
      loaderSize: 20,
      iconSpacing: 8,
      padding: EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      textStyle: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    ),
  ],
)
```

### Available theme properties

| Property | Description |
| --- | --- |
| `primaryColor` | Primary button background |
| `primaryForegroundColor` | Primary button foreground |
| `dangerColor` | Danger button background |
| `dangerForegroundColor` | Danger button foreground |
| `outlineColor` | Default outline border color |
| `outlineForegroundColor` | Outline button foreground |
| `gradientForegroundColor` | Gradient button foreground |
| `disabledBackgroundColor` | Background used for disabled buttons |
| `disabledForegroundColor` | Disabled foreground color |
| `loaderColor` | Default loading indicator color |
| `overlayColor` | InkWell interaction overlay |
| `textStyle` | Default button text style |
| `height` | Default button height |
| `borderRadius` | Default corner radius |
| `loaderSize` | Default loading indicator size |
| `iconSpacing` | Space between text and icons |
| `padding` | Default button content padding |
| `shadow` | Default button shadows |

### Light and dark themes

Use a separate extension instance for each brightness:

```dart
MaterialApp(
  theme: ThemeData(
    brightness: Brightness.light,
    extensions: const [
      CustomButtonTheme(
        primaryColor: Colors.blue,
        primaryForegroundColor: Colors.white,
      ),
    ],
  ),
  darkTheme: ThemeData(
    brightness: Brightness.dark,
    extensions: const [
      CustomButtonTheme(
        primaryColor: Colors.lightBlue,
        primaryForegroundColor: Colors.black,
      ),
    ],
  ),
  themeMode: ThemeMode.system,
)
```

`CustomButtonTheme` implements `copyWith` and `lerp`, so it participates in Flutter theme updates and theme transitions.

### Per-button overrides

Values passed directly to a button take precedence over the corresponding theme defaults.

```dart
PrimaryButton(
  text: 'Custom Button',
  color: Colors.deepPurple,
  textColor: Colors.white,
  height: 56,
  borderRadius: 28,
  onTap: () {},
)
```

## ⏳ Loading and Disabled States

Set `isLoading` to show a progress indicator. Set `enabled` to `false` to disable interaction.

```dart
PrimaryButton(
  text: 'Saving...',
  isLoading: true,
  onTap: () {},
)

PrimaryButton(
  text: 'Submit',
  enabled: false,
  onTap: () {},
)
```

A button is also non-interactive when `onTap` is `null`.

## 🧱 Custom Content and Layout

Use `child` when you need complete control over the button's content. When `child` is supplied, do not combine it with `text`, `icon`, or `rightIcon`.

```dart
PrimaryButton(
  child: const Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(Icons.check),
      SizedBox(width: 8),
      Text('Custom content'),
    ],
  ),
  onTap: () {},
)
```

Use `expand: true` to request a full-width button:

```dart
PrimaryButton(
  text: 'Continue',
  expand: true,
  onTap: () {},
)
```

For leading and trailing icons:

```dart
PrimaryButton(
  text: 'Upload',
  icon: const Icon(Icons.upload),
  rightIcon: const Icon(Icons.arrow_forward),
  onTap: () {},
)
```

## 📱 Example App

A button gallery is included in the `example/` directory. It demonstrates the available button variants, icon buttons, loading and disabled states, per-button customization, and theme configuration.

Run the example:

```bash
cd example
flutter pub get
flutter run
```

## 🧪 Testing

Run static analysis and tests from the package root:

```bash
flutter analyze
flutter test
```

## 🤝 Contributing

Contributions, bug reports, issues, and feature requests are welcome. Please include a clear description of the change and relevant reproduction steps when reporting a bug.

## 📄 License

See the [LICENSE](LICENSE) file for license details.
