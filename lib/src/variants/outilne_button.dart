import 'package:custom_button/custom_button.dart';
import 'package:flutter/material.dart';

/// An outlined button built on top of [CustomButton].
///
/// This button:
/// - Has a transparent background
/// - Draws a border around the button
/// - Supports loading and disabled states
///
/// This is useful for secondary or less-prominent actions.
class OutlineButton extends CustomButton {
  /// Creates an outlined button.
  ///
  /// The [text] parameter is typically used as the button label.
  OutlineButton({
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
    Color borderColor = Colors.blue,
    Color? textColor,
  }) : super(
         color: Colors.transparent,
         textColor: textColor ?? borderColor,
         side: BorderSide(color: borderColor),
         shadow: const [],
       );
}

/// An outlined icon-only button built on top of [CustomButton].
///
/// This button:
/// - Shows only an icon (no text)
/// - Has a transparent background
/// - Draws a border around the button
/// - Supports loading and disabled states
///
/// This is useful for secondary or less-prominent icon actions.
class OutlineIconButton extends CustomButton {
  /// Creates an outlined icon-only button.
  ///
  /// The [icon] parameter is required.
  /// The [size] controls both width and height of the button.
  OutlineIconButton({
    super.key,
    required Widget icon,
    super.onTap,
    super.isLoading,
    super.enabled,
    double size = 44,
    double borderRadius = 10,
    Color borderColor = Colors.blue,
    Color? iconColor,
  }) : super(
         icon: IconTheme(
           data: IconThemeData(color: iconColor ?? borderColor),
           child: icon,
         ),
         height: size,
         width: size,
         padding: EdgeInsets.zero,
         borderRadius: borderRadius,
         color: Colors.transparent,
         side: BorderSide(color: borderColor),
         shadow: const [],
       );
}
