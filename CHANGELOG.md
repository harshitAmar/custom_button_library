# Changelog

All notable changes to this package will be documented in this file.

## 0.0.1

🎉 Initial release

### Added

- Core `CustomButton` engine
- `PrimaryButton`
- `OutlineButton`
- `GradientButton`
- `DangerButton`
- `IconOnlyButton`
- `OutlineIconButton`
- `GradientIconButton`
- Loading state support
- Disabled state support
- Left and right icon support
- Full customization options (colors, radius, shadows, borders, decoration)
- Assertions for safe API usage
- Example app with component gallery
- Widget tests

## 0.0.2

- Description changed
- Repository verified

## 0.0.3

- Padding fixed
- Spacing fixed

## 1.0.0

### Added

- Added `CustomButtonTheme`, a Flutter `ThemeExtension` for application-wide button styling.
- Added theme configuration for button variant colors, foreground colors, disabled colors, loader, overlay, text style, dimensions, padding, icon spacing, and shadows.
- Added `copyWith` and `lerp` implementations to support theme updates and animated theme transitions.
- Added light and dark theme configuration to the example application.
- Added custom `child` support for fully customized button content.
- Added `expand` support for full-width buttons.
- Added tooltip and semantic label support for accessibility.
- Added configurable loader size and loader color.
- Added theme-aware defaults while preserving per-button overrides.
- Updated README with theming documentation and usage examples.

### Improved

- Refined the shared button implementation to keep behavior consistent across variants.
- Improved Material interaction feedback using `InkWell`.
- Improved loading and disabled interaction handling.
- Improved icon and text layout, including leading and trailing icons.
- Updated the example gallery to demonstrate theme configuration and new customization options.

### Fixed

- Fixed theme interpolation for configurable dimensions and colors.
- Fixed outline button styling to use the configured outline color.

## 1.1.0

### Added

- Added `CustomButtonInteraction` (`inkWell`, `gestureDetector`) to configure the button interaction mechanism globally via `CustomButtonTheme.interaction` or per button via `interaction`.
- Added `SecondaryButton` and `CustomButtonVariant.secondary`.
- Added full gesture callback support across `CustomButton` and all variants: `onTapDown`, `onTapUp`, `onTapCancel`, `onLongPress`, `onDoubleTap`, and `onSecondaryTap`.
- Added focus, hover, cursor, and feedback APIs: `focusNode`, `autofocus`, `onFocusChange`, `onHover`, `mouseCursor`, `enableFeedback`, `splashColor`, `highlightColor`, `hoverColor`, `focusColor`, and `overlayColor`.
- Added layout, shape, loader, and typography customization options across `CustomButton` and variants: `minWidth`, `minHeight`, `borderColor`, `borderWidth`, `shape`, `elevation`, `iconSize`, `loader`, `loaderStrokeWidth`, `animationDuration`, `textAlign`, `textOverflow`, `maxLines`, and `excludeFromSemantics`.
- Expanded `CustomButtonTheme` with variant colors (`standardColor`, `standardForegroundColor`, `standardBorderColor`, `secondaryColor`, `secondaryForegroundColor`, `outlineBackgroundColor`, `gradient`), `WidgetStateProperty` support (`backgroundColor`, `foregroundColor`, `borderColor`, `stateOverlayColor`, `mouseCursor`), loading/disabled state properties (`disabledBorderColor`, `loadingBackgroundColor`, `loadingForegroundColor`, `loadingBorderColor`), typography (`textOverflow`, `textAlign`, `maxLines`), dimensions (`minHeight`, `minWidth`, `width`, `borderWidth`, `margin`, `iconSize`, `loaderStrokeWidth`), and decoration/motion properties (`borderSide`, `shape`, `elevation`, `clipBehavior`, `decoration`, `animationDuration`).
- Added `CustomButtonTheme.of(context)`, `==`, and `hashCode`.
- Expanded test suite with interaction, theme, rendering, semantics, and regression tests.

### Changed

- Unified all variants (`PrimaryButton`, `SecondaryButton`, `OutlineButton`, `GradientButton`, `DangerButton`, `IconOnlyButton`, `OutlineIconButton`, `GradientIconButton`) around the shared `CustomButton` state and rendering engine.
- Made `GradientButton.gradient` and `GradientIconButton.gradient` optional so they can inherit `CustomButtonTheme.gradient`.
- Replaced hardcoded variant fallback colors (`Colors.blue`, `Colors.red`, `Colors.white`) with `ColorScheme` defaults.

### Improved

- Upgraded the `example/` app into an interactive Material 3 showcase with runtime `InkWell`/`GestureDetector` switching, Light/Dark/System theme controls, palette selection, and a live callback event log.
- Improved `CustomButtonTheme.lerp` to smoothly interpolate padding, shadows, border sides, shapes, gradients, decorations, `WidgetStateProperty` colors, and durations.
- Improved `Semantics` and `Tooltip` integration so both interaction modes expose consistent accessibility flags, labels, tooltips, and actions.

### Fixed

- Fixed `disabledForegroundColor` not being applied to text, icons, custom children, and icon-only buttons.
- Fixed `OutlineButton` and `OutlineIconButton` ignoring `CustomButtonTheme.outlineColor` due to hardcoded `BorderSide`.
- Fixed `IconOnlyButton`, `OutlineIconButton`, and `GradientIconButton` overriding inherited `IconTheme` colors with `IconThemeData(color: null)`.
- Fixed `isLoading: true` turning buttons visually disabled and shrinking button dimensions when width was unconstrained.
- Fixed duplicate `margin` application and missing `DefaultTextStyle`/`IconTheme`/`expand` handling when custom `decoration` was supplied.
- Fixed unused `clipBehavior` parameter and outer `boxShadow` clipping.
- Fixed spacing between leading and trailing icons when `text` is omitted.
