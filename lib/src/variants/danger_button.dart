import 'package:flutter/material.dart';
import '../button.dart';

/// Destructive action button.
class DangerButton extends CustomButton {
  const DangerButton({
    super.key, super.text, super.child, super.onTap, super.isLoading,
    super.enabled, super.icon, super.rightIcon, super.width, super.height,
    super.margin, super.padding, super.borderRadius, super.loaderColor,
    super.loaderSize, super.alignment, super.style, super.shadow,
    super.semanticLabel, super.tooltip, super.expand,
    Color? color, Color? textColor,
  }) : super(color: color, textColor: textColor, variant: CustomButtonVariant.danger);
}
