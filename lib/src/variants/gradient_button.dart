import 'package:custom_button_library/custom_button_library.dart';
import 'package:flutter/material.dart';

/// A gradient-filled button built on top of [CustomButton].
///
/// This button:
/// - Uses a gradient background
/// - Supports loading and disabled states
/// - Can show text and/or icons
///
/// This is useful for primary or highlighted call-to-action buttons.
class GradientButton extends CustomButton {
  /// Creates a gradient button.
  ///
  /// The [gradient] parameter is required.
  const GradientButton({
    super.key,
    super.text,
    super.onTap,
    super.isLoading,
    super.enabled,
    super.icon,
    super.rightIcon,
    super.width,
    super.height,
    super.margin,
    super.padding,
    super.borderRadius,
    super.loaderColor,
    super.loaderSize,
    super.alignment,
    required Gradient super.gradient,
    Color? textColor,
  }) : super(textColor: textColor ?? Colors.white);
}

/// A gradient-filled icon-only button built on top of [CustomButton].
///
/// This button:
/// - Shows only an icon (no text)
/// - Uses a gradient background
/// - Supports loading and disabled states
/// - Has a fixed width and height (controlled by [size])
///
/// This is useful for primary or highlighted icon actions.
class GradientIconButton extends CustomButton {
  /// Creates a gradient icon-only button.
  ///
  /// The [icon] and [gradient] parameters are required.
  /// The [size] controls both width and height of the button.
  GradientIconButton({
    super.key,
    required Widget icon,
    required Gradient gradient,
    super.onTap,
    super.isLoading,
    super.enabled,
    double size = 44,
    double borderRadius = 10,
    Color? iconColor,
  }) : super(
         icon: IconTheme(
           data: IconThemeData(color: iconColor ?? Colors.white),
           child: icon,
         ),
         height: size,
         width: size,
         padding: EdgeInsets.zero,
         borderRadius: borderRadius,
         gradient: gradient,
       );
}
