# Custom Button Library

A production-ready, theme-aware Flutter button library built on a single shared rendering and interaction engine.

Configure application-wide defaults with Flutter's `ThemeExtension` (`CustomButtonTheme`), switch between Material `InkWell` ripples and `GestureDetector` interactions globally or per button, and customize every variant, state, callback, shape, and loader cleanly.

## Features

- **Unified Button Engine**: Shared `CustomButton` core powering all variants with consistent sizing, clipping, loading, disabled, and accessibility behavior.
- **Built-in Variants**: `CustomButton` (standard), `PrimaryButton`, `SecondaryButton`, `OutlineButton`, `GradientButton`, `DangerButton`, `IconOnlyButton`, `OutlineIconButton`, and `GradientIconButton`.
- **Configurable Interaction Mechanism**: Choose `CustomButtonInteraction.inkWell` (default Material ripple/highlight/splash) or `CustomButtonInteraction.gestureDetector` (no ink splash) at the theme level or per button.
- **Full Gesture Callback Support**: `onTap`, `onTapDown`, `onTapUp`, `onTapCancel`, `onLongPress`, `onDoubleTap`, and `onSecondaryTap`.
- **Comprehensive `ThemeExtension`**: Configure variant colors, `WidgetStateProperty` state overrides, dimensions, borders, `ShapeBorder`, typography, shadows, elevation, clipping, overlays, cursors, and loaders via `CustomButtonTheme`.
- **Light, Dark & Animated Themes**: Automatic `ColorScheme` and `TextTheme` fallbacks with complete `copyWith` and `lerp` interpolation.
- **Dimension-Preserving Loading**: Switching `isLoading` keeps exact button dimensions without layout jumps, with support for custom `loader` widgets.
- **Accessibility & Focus**: Built-in `Semantics`, `Tooltip`, `FocusNode`, `autofocus`, `onFocusChange`, `onHover`, and keyboard activation support.

## Installation

Add the package to your Flutter project:

```bash
flutter pub add custom_button_library
```

Or add it manually to `pubspec.yaml`:

```yaml
dependencies:
  custom_button_library: ^1.1.0
```

Import the package:

```dart
import 'package:custom_button_library/custom_button_library.dart';
```

## Basic Usage

```dart
PrimaryButton(
  text: 'Save',
  onTap: () {
    // Handle tap.
  },
)
```

## Button Variants

### Standard Button (`CustomButton`)

```dart
CustomButton(
  text: 'Learn More',
  onTap: () {},
)
```

### Primary Button

```dart
PrimaryButton(
  text: 'Continue',
  onTap: () {},
)
```

### Secondary Button

```dart
SecondaryButton(
  text: 'Save Draft',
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

Customize its border color, width, and text color:

```dart
OutlineButton(
  text: 'Custom Outline',
  borderColor: Colors.orange,
  borderWidth: 2,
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

When `CustomButtonTheme.gradient` is configured, `gradient` can also be omitted on `GradientButton`.

### Danger Button

```dart
DangerButton(
  text: 'Delete',
  icon: const Icon(Icons.delete_outline),
  onTap: () {},
)
```

### Icon-Only Buttons

```dart
IconOnlyButton(
  icon: const Icon(Icons.edit),
  tooltip: 'Edit',
  semanticLabel: 'Edit item',
  onTap: () {},
)

OutlineIconButton(
  icon: const Icon(Icons.delete_outline),
  borderColor: Colors.red,
  iconColor: Colors.red,
  onTap: () {},
)

GradientIconButton(
  icon: const Icon(Icons.add),
  gradient: const LinearGradient(
    colors: [Colors.green, Colors.teal],
  ),
  onTap: () {},
)
```

## Interaction Mechanism Configuration

Control whether buttons use Material `InkWell` or `GestureDetector` globally via `CustomButtonTheme.interaction`, or override it on an individual button:

```dart
// Global theme default
ThemeData(
  useMaterial3: true,
  extensions: const [
    CustomButtonTheme(
      interaction: CustomButtonInteraction.gestureDetector,
    ),
  ],
)

// Per-button override
PrimaryButton(
  text: 'With Ripple',
  interaction: CustomButtonInteraction.inkWell,
  onTap: () {},
)
```

- `CustomButtonInteraction.inkWell` (default): Renders `Material`, `Ink`, and `InkWell` with splash, highlight, hover, focus, and overlay colors clipped to the button's shape.
- `CustomButtonInteraction.gestureDetector`: Renders with `GestureDetector`, `MouseRegion`, and `FocusableActionDetector` with no Material ink ripple or splash effects while preserving focus, hover, cursor, and keyboard activation.

## Supported Callbacks

All button variants support:

| Callback | Type | Description |
| --- | --- | --- |
| `onTap` | `GestureTapCallback?` | Primary tap / keyboard activation |
| `onTapDown` | `GestureTapDownCallback?` | Pointer down (`TapDownDetails`) |
| `onTapUp` | `GestureTapUpCallback?` | Pointer up (`TapUpDetails`) |
| `onTapCancel` | `GestureTapCancelCallback?` | Cancelled tap gesture |
| `onLongPress` | `GestureLongPressCallback?` | Long press gesture |
| `onDoubleTap` | `GestureTapCallback?` | Double tap gesture |
| `onSecondaryTap` | `GestureTapCallback?` | Secondary button tap (e.g. right-click) |
| `onHover` | `ValueChanged<bool>?` | Mouse hover enter/exit |
| `onFocusChange` | `ValueChanged<bool>?` | Keyboard/focus state change |

```dart
PrimaryButton(
  text: 'Interactive',
  onTap: () {},
  onTapDown: (details) {},
  onTapUp: (details) {},
  onTapCancel: () {},
  onLongPress: () {},
  onDoubleTap: () {},
  onSecondaryTap: () {},
)
```

> **Platform note on `onSecondaryTap`:** Secondary taps are triggered by mouse, trackpad, or stylus secondary-button events on desktop and web platforms. On touch-only mobile devices without a pointing device, secondary-button pointer events are generally not generated by the OS. On Flutter web, the host page may also show the browser's default context menu unless prevented by the app.

All callbacks are automatically suppressed when `enabled` is `false` or `isLoading` is `true`.

## Complete Theming (`CustomButtonTheme`)

Add `CustomButtonTheme` to `ThemeData.extensions`. Every property is optional; omitted values fall back to `ThemeData.colorScheme` and `ThemeData.textTheme`.

```dart
ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
  extensions: [
    CustomButtonTheme(
      interaction: CustomButtonInteraction.inkWell,
      primaryColor: Colors.indigo,
      primaryForegroundColor: Colors.white,
      secondaryColor: Colors.indigo.shade50,
      secondaryForegroundColor: Colors.indigo.shade900,
      dangerColor: Colors.red.shade700,
      dangerForegroundColor: Colors.white,
      outlineColor: Colors.indigo,
      outlineForegroundColor: Colors.indigo,
      gradient: const LinearGradient(colors: [Colors.indigo, Colors.teal]),
      gradientForegroundColor: Colors.white,
      disabledBackgroundColor: Colors.black12,
      disabledForegroundColor: Colors.black38,
      disabledBorderColor: Colors.black12,
      height: 48,
      borderRadius: 12,
      borderWidth: 1.5,
      iconSize: 20,
      iconSpacing: 8,
      loaderSize: 20,
      loaderStrokeWidth: 2.2,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
    ),
  ],
)
```

### `CustomButtonTheme` Properties

| Category | Properties |
| --- | --- |
| **Interaction** | `interaction`, `enableFeedback`, `mouseCursor` |
| **Variant Colors** | `standardColor`, `standardForegroundColor`, `standardBorderColor`, `primaryColor`, `primaryForegroundColor`, `secondaryColor`, `secondaryForegroundColor`, `dangerColor`, `dangerForegroundColor`, `outlineColor`, `outlineBackgroundColor`, `outlineForegroundColor`, `gradient`, `gradientForegroundColor` |
| **State Properties** | `backgroundColor`, `foregroundColor`, `borderColor`, `stateOverlayColor` (`WidgetStateProperty`) |
| **Disabled & Loading** | `disabledBackgroundColor`, `disabledForegroundColor`, `disabledBorderColor`, `loadingBackgroundColor`, `loadingForegroundColor`, `loadingBorderColor`, `loaderColor` |
| **Overlays** | `splashColor`, `highlightColor`, `hoverColor`, `focusColor`, `overlayColor` |
| **Dimensions** | `height`, `minHeight`, `width`, `minWidth`, `borderRadius`, `borderWidth`, `padding`, `margin`, `iconSize`, `iconSpacing`, `loaderSize`, `loaderStrokeWidth` |
| **Typography** | `textStyle`, `textOverflow`, `textAlign`, `maxLines` |
| **Decoration & Motion** | `borderSide`, `shape`, `shadow`, `elevation`, `clipBehavior`, `decoration`, `animationDuration` |

## Light and Dark Themes

`CustomButtonTheme` implements `copyWith` and `lerp`, participating seamlessly in `ThemeMode.system`, runtime theme switching, and `AnimatedTheme` transitions. When no `CustomButtonTheme` is supplied, buttons adapt automatically to light and dark `ColorScheme`s.

```dart
MaterialApp(
  theme: ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.indigo,
      brightness: Brightness.light,
    ),
  ),
  darkTheme: ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.indigo,
      brightness: Brightness.dark,
    ),
  ),
  themeMode: ThemeMode.system,
)
```

## Button State Customization

Use `WidgetStateProperty` on `CustomButtonTheme` to style `hovered`, `pressed`, `focused`, and `disabled` states dynamically:

```dart
CustomButtonTheme(
  backgroundColor: WidgetStateProperty.resolveWith((states) {
    if (states.contains(WidgetState.disabled)) return Colors.grey.shade300;
    if (states.contains(WidgetState.pressed)) return Colors.indigo.shade800;
    if (states.contains(WidgetState.hovered)) return Colors.indigo.shade600;
    return null; // Fall back to variant default.
  }),
  borderColor: WidgetStateProperty.resolveWith((states) {
    if (states.contains(WidgetState.focused)) return Colors.amber;
    return null;
  }),
)
```

## Loading and Disabled States

```dart
PrimaryButton(
  text: 'Submit',
  isLoading: true,
  onTap: () {}, // Ignored while loading; dimensions remain unchanged.
)

PrimaryButton(
  text: 'Custom Loader',
  isLoading: true,
  loader: const SizedBox(
    width: 18,
    height: 18,
    child: CircularProgressIndicator(strokeWidth: 2.5),
  ),
  onTap: () {},
)

OutlineButton(
  text: 'Disabled',
  enabled: false,
  onTap: () {},
)
```

A button is also non-interactive when all gesture callbacks are `null`.

## Custom Decoration, Shapes, and Gradients

```dart
PrimaryButton(
  text: 'Pill Button',
  shape: const StadiumBorder(),
  elevation: 3,
  onTap: () {},
)

GradientButton(
  text: 'Elevated Gradient',
  gradient: const LinearGradient(colors: [Colors.pink, Colors.orange]),
  shadow: [
    BoxShadow(
      color: Colors.pink.withValues(alpha: 0.35),
      blurRadius: 12,
      offset: const Offset(0, 6),
    ),
  ],
  onTap: () {},
)

CustomButton(
  text: 'Custom Box',
  decoration: BoxDecoration(
    color: Colors.teal.shade50,
    borderRadius: BorderRadius.circular(14),
    border: Border.all(color: Colors.teal, width: 1.5),
  ),
  textColor: Colors.teal.shade900,
  onTap: () {},
)
```

## Accessibility

- Buttons expose `Semantics(button: true, enabled: ..., label: ..., tooltip: ...)`.
- Provide `semanticLabel` on icon-only buttons (`IconOnlyButton`, `OutlineIconButton`, `GradientIconButton`) so screen readers announce the button's purpose clearly.
- Provide `tooltip` to display hover/long-press help text and merge tooltip semantics.
- Both `inkWell` and `gestureDetector` modes support `focusNode`, `autofocus`, `onFocusChange`, and keyboard activation (`Enter` / `Space`).

## Example App

The `example/` directory contains an interactive Material 3 showcase where you can:

- Switch between `CustomButtonInteraction.inkWell` and `CustomButtonInteraction.gestureDetector` at runtime.
- Toggle Light, Dark, and System theme modes, brand palettes, and `CustomButtonTheme`.
- Inspect live callback counters and event logs for all 7 gesture callbacks.
- Explore all button variants, states, shapes, custom loaders, shadows, and layouts.

Run the example:

```bash
cd example
flutter pub get
flutter run
```

## Testing

Run static analysis and the full test suite from the package root:

```bash
flutter analyze
flutter test
```

## Migration Notes (1.0.0 -> 1.1.0)

Version `1.1.0` is backward-compatible with `1.0.0` callers:

- `OutlineButton` and `OutlineIconButton` no longer hardcode `Colors.blue` when `borderColor` is omitted; they now resolve `CustomButtonTheme.outlineColor` or `ColorScheme.primary`. Pass `borderColor: Colors.blue` explicitly if you relied on the previous hardcoded blue.
- `DangerButton` now falls back to `ColorScheme.error` / `ColorScheme.onError` instead of hardcoded `Colors.red` / `Colors.white`.
- `isLoading: true` no longer switches the button background into `disabledBackgroundColor`, and button dimensions are preserved while loading.
- `IconOnlyButton`, `OutlineIconButton`, and `GradientIconButton` now inherit theme foreground and disabled foreground colors when `iconColor` is omitted.

## Contributing

Contributions, bug reports, issues, and feature requests are welcome. Please include a clear description and reproduction steps when reporting an issue.

## License

See the [LICENSE](LICENSE) file for license details.
