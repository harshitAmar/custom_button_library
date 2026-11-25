import 'package:flutter/material.dart';
import '../button.dart';

/// Outlined secondary action button.
class OutlineButton extends CustomButton {
  OutlineButton({
    super.key, super.text, super.child, super.onTap, super.isLoading,
    super.enabled, super.icon, super.rightIcon, super.width, super.height,
    super.margin, super.padding, super.borderRadius, super.loaderColor,
    super.loaderSize, super.alignment, super.style, super.semanticLabel,
    super.tooltip, super.expand,
    Color? borderColor, Color? textColor,
  }) : super(
    color: Colors.transparent,
    textColor: textColor,
    side: BorderSide(color: borderColor ?? Colors.blue),
    variant: CustomButtonVariant.outline,
  );
}

/// Outlined icon-only action button.
class OutlineIconButton extends CustomButton {
  OutlineIconButton({
    super.key, required Widget icon, super.onTap, super.isLoading,
    super.enabled, double size = 44, super.borderRadius = 10,
    Color? borderColor, Color? iconColor, super.tooltip,
    super.semanticLabel,
  }) : super(
    icon: IconTheme(data: IconThemeData(color: iconColor), child: icon),
    height: size, width: size, padding: EdgeInsets.zero,
    color: Colors.transparent,
    side: BorderSide(color: borderColor ?? Colors.blue),
    variant: CustomButtonVariant.outline,
  );
}
