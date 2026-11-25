import 'package:flutter/material.dart';
import '../button.dart';

/// Gradient-filled action button.
class GradientButton extends CustomButton {
  const GradientButton({
    super.key, super.text, super.child, super.onTap, super.isLoading,
    super.enabled, super.icon, super.rightIcon, super.width, super.height,
    super.margin, super.padding, super.borderRadius, super.loaderColor,
    super.loaderSize, super.alignment, super.style, super.shadow,
    super.semanticLabel, super.tooltip, super.expand,
    required Gradient gradient, Color? textColor,
  }) : super(gradient: gradient, textColor: textColor,
            variant: CustomButtonVariant.gradient);
}

/// Gradient icon-only button.
class GradientIconButton extends CustomButton {
  GradientIconButton({
    super.key, required Widget icon, required Gradient gradient,
    super.onTap, super.isLoading, super.enabled, double size = 44,
    double borderRadius = 10, Color? iconColor, super.tooltip,
    super.semanticLabel,
  }) : super(
    icon: IconTheme(data: IconThemeData(color: iconColor), child: icon),
    height: size, width: size, padding: EdgeInsets.zero,
    borderRadius: borderRadius, gradient: gradient,
    variant: CustomButtonVariant.gradient,
  );
}
