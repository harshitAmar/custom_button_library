import 'package:flutter/material.dart';
import 'custom_button_theme.dart';

enum CustomButtonVariant { standard, primary, danger, outline, gradient }

/// A theme-aware button with loading, disabled, icon, and custom-content support.
///
/// Explicit constructor values take precedence over [CustomButtonTheme].
class CustomButton extends StatelessWidget {
  final Color? color;
  final Gradient? gradient;
  final double? height;
  final double? width;
  final TextStyle? style;
  final Color? textColor;
  final bool isLoading;
  final bool enabled;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final BorderSide? side;
  final List<BoxShadow>? shadow;
  final Decoration? decoration;
  final String? text;
  final Widget? child;
  final Widget? icon;
  final Widget? rightIcon;
  final VoidCallback? onTap;
  final Color? loaderColor;
  final double? loaderSize;
  final AlignmentGeometry alignment;
  final double? iconSpacing;
  final CustomButtonVariant variant;
  final String? semanticLabel;
  final String? tooltip;
  final bool expand;
  final Clip clipBehavior;

  const CustomButton({
    super.key,
    this.color,
    this.gradient,
    this.height,
    this.width,
    this.style,
    this.textColor,
    this.isLoading = false,
    this.enabled = true,
    this.margin,
    this.padding,
    this.borderRadius,
    this.side,
    this.shadow,
    this.decoration,
    this.text,
    this.child,
    this.icon,
    this.rightIcon,
    this.onTap,
    this.loaderColor,
    this.loaderSize,
    this.alignment = Alignment.center,
    this.iconSpacing,
    this.variant = CustomButtonVariant.standard,
    this.semanticLabel,
    this.tooltip,
    this.expand = false,
    this.clipBehavior = Clip.antiAlias,
  }) : assert(gradient == null || color == null,
            'Provide either color or gradient, not both.'),
       assert(height == null || height > 0, 'Height must be greater than 0.'),
       assert(loaderSize == null || loaderSize > 0, 'Loader size must be greater than 0.'),
       assert(child == null || (text == null && icon == null && rightIcon == null),
            'Use child alone; do not combine it with text or icons.');

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final custom = theme.extension<CustomButtonTheme>();
    final scheme = theme.colorScheme;
    final variantColor = switch (variant) {
      CustomButtonVariant.primary => custom?.primaryColor ?? scheme.primary,
      CustomButtonVariant.danger => custom?.dangerColor ?? Colors.red,
      CustomButtonVariant.outline => custom?.outlineColor ?? scheme.primary,
      CustomButtonVariant.gradient => null,
      CustomButtonVariant.standard => null,
    };
    final variantText = switch (variant) {
      CustomButtonVariant.primary => custom?.primaryForegroundColor ?? scheme.onPrimary,
      CustomButtonVariant.danger => custom?.dangerForegroundColor ?? Colors.white,
      CustomButtonVariant.outline => custom?.outlineForegroundColor ?? scheme.primary,
      CustomButtonVariant.gradient => custom?.gradientForegroundColor ?? Colors.white,
      CustomButtonVariant.standard => null,
    };
    final effectiveColor = color ?? variantColor ?? Colors.transparent;
    final effectiveTextColor = textColor ?? variantText ?? scheme.onSurface;
    final radius = borderRadius ?? custom?.borderRadius ?? 8;
    final effectiveHeight = height ?? custom?.height ?? 48;
    final effectivePadding = padding ?? custom?.padding ??
        const EdgeInsets.symmetric(horizontal: 16, vertical: 10);
    final effectiveLoaderSize = loaderSize ?? custom?.loaderSize ?? 22;
    final effectiveLoaderColor = loaderColor ?? custom?.loaderColor ?? effectiveTextColor;
    final effectiveStyle = (style ?? custom?.textStyle ?? theme.textTheme.labelLarge)
        ?.copyWith(color: effectiveTextColor);
    final isEnabled = enabled && !isLoading && onTap != null;

    final content = isLoading
        ? SizedBox(
            key: const ValueKey('custom-button-loader'),
            width: effectiveLoaderSize,
            height: effectiveLoaderSize,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation(effectiveLoaderColor),
            ),
          )
        : child ?? Row(
            key: const ValueKey('custom-button-content'),
            mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) icon!,
              if (text != null && (icon != null || rightIcon != null))
                SizedBox(width: iconSpacing ?? custom?.iconSpacing ?? 8),
              if (text != null)
                Flexible(
                  child: Text(text!, maxLines: 1, overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center, style: effectiveStyle),
                ),
              if (rightIcon != null) ...[
                if (text != null) SizedBox(width: iconSpacing ?? custom?.iconSpacing ?? 8),
                rightIcon!,
              ],
            ],
          );

    final effectiveSide = side ?? (variant == CustomButtonVariant.outline
        ? BorderSide(color: variantColor ?? scheme.primary)
        : BorderSide.none);
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: effectiveSide,
    );
    final effectiveDecoration = decoration ?? BoxDecoration(
      color: isEnabled ? effectiveColor : (custom?.disabledBackgroundColor ?? scheme.onSurface.withOpacity(.12)),
      gradient: isEnabled ? gradient : null,
      borderRadius: BorderRadius.circular(radius),
      border: effectiveSide.style == BorderStyle.none ? null : Border.fromBorderSide(effectiveSide),
      boxShadow: shadow ?? custom?.shadow,
    );

    Widget button = Material(
      color: Colors.transparent,
      child: Ink(
        decoration: effectiveDecoration,
        child: InkWell(
          onTap: isEnabled ? onTap : null,
          borderRadius: BorderRadius.circular(radius),
          customBorder: shape,
          overlayColor: custom?.overlayColor == null
              ? null
              : WidgetStatePropertyAll(custom!.overlayColor),
          child: Container(
            height: effectiveHeight,
            width: width ?? (expand ? double.infinity : null),
            padding: effectivePadding,
            alignment: alignment,
            child: DefaultTextStyle(
              style: effectiveStyle ?? const TextStyle(),
              child: IconTheme(
                data: IconThemeData(color: effectiveTextColor),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 180),
                  child: content,
                ),
              ),
            ),
          ),
        ),
      ),
    );

    if (decoration != null) {
      button = Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isEnabled ? onTap : null,
          borderRadius: BorderRadius.circular(radius),
          child: Container(
            height: effectiveHeight, width: width, margin: margin,
            padding: effectivePadding, alignment: alignment,
            decoration: decoration, child: content,
          ),
        ),
      );
    }
    if (margin != null) button = Padding(padding: margin!, child: button);
    if (tooltip != null) button = Tooltip(message: tooltip!, child: button);
    return Semantics(
      button: true,
      enabled: isEnabled,
      label: semanticLabel ?? text,
      child: button,
    );
  }
}
