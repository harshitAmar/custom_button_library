import 'package:custom_button_library/custom_button_library.dart';
import 'package:flutter/material.dart';

/// A destructive action button built on top of [CustomButton].
///
/// This button:
/// - Uses a red background color
/// - Supports loading and disabled states
/// - Should be used for destructive or irreversible actions (e.g. Delete)
class DangerButton extends CustomButton {
  /// Creates a danger (destructive) button.
  ///
  /// The [text] parameter is typically used as the button label.
  const DangerButton({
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
  }) : super(color: Colors.red, textColor: Colors.white);
}
