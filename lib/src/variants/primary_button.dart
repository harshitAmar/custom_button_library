import 'package:flutter/material.dart';
import '../button.dart';

/// Filled primary action button.
class PrimaryButton extends CustomButton {
  const PrimaryButton({
    super.key, super.text, super.child, super.onTap, super.isLoading,
    super.enabled, super.icon, super.rightIcon, super.width, super.height,
    super.margin, super.padding, super.borderRadius, super.loaderColor,
    super.loaderSize, super.alignment, super.style, super.shadow,
    super.semanticLabel, super.tooltip, super.expand,
    Color? color, Color? textColor,
  }) : super(color: color, textColor: textColor, variant: CustomButtonVariant.primary);
}

/// Compact filled icon button.
class IconOnlyButton extends CustomButton {
  IconOnlyButton({
    super.key, required Widget icon, super.onTap, super.isLoading,
    super.enabled, double size = 44, EdgeInsetsGeometry? padding,
    super.borderRadius = 10, Color? color, Color? iconColor,
    super.shadow, super.tooltip, super.semanticLabel,
  }) : super(
    icon: IconTheme(data: IconThemeData(color: iconColor), child: icon),
    height: size, width: size, padding: padding ?? EdgeInsets.zero,
    color: color, variant: CustomButtonVariant.primary,
  );
}
