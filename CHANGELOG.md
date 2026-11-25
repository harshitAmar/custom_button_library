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
