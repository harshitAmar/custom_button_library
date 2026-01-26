import 'package:custom_button/custom_button.dart';
import 'package:flutter/material.dart';


/// A filled primary action button built on top of [CustomButton].
///
/// This button:
/// - Uses a solid background color
/// - Shows text and/or icons
/// - Supports loading and disabled states
///
/// This should be used for the main call-to-action in a screen.
  /// Creates a primary filled button.
  ///
  /// The [text] parameter is typically used as the button label.
class PrimaryButton extends CustomButton {
  PrimaryButton({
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
    Color? color,
    Color? textColor,
  }) : super(color: color ?? Colors.blue, textColor: textColor ?? Colors.white);
}
/// A square/rounded icon-only button built on top of [CustomButton].
///
/// This button:
/// - Shows only an icon (no text)
/// - Supports loading and disabled states
/// - Has a fixed width and height (controlled by [size])
/// - Uses a solid background color
///
/// This is useful for toolbar actions, small actions, and icon actions.
class IconOnlyButton extends CustomButton {
  /// Creates a filled icon-only button.
  ///
  /// The [icon] parameter is required.
  /// The [size] controls both width and height of the button.
  IconOnlyButton({
    super.key,
    required Widget icon,
    super.onTap,
    super.isLoading,
    super.enabled,
    double size = 44,
    EdgeInsetsGeometry? padding,
    double borderRadius = 10,
    Color? color,
    Color? iconColor,
    List<BoxShadow>? shadow,
  }) : super(
         icon: IconTheme(
           data: IconThemeData(color: iconColor),
           child: icon,
         ),
         height: size,
         width: size,
         padding: padding ?? EdgeInsets.zero,
         borderRadius: borderRadius,
         color: color ?? Colors.grey.shade200,
         shadow: shadow,
       );
}
