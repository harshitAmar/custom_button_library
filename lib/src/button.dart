import 'package:flutter/material.dart';

/// A highly customizable button widget that supports:
/// - Solid color or gradient background
/// - Loading state
/// - Optional left and right icons
/// - Custom shadows, borders, radius, padding, margin
/// - Disabled state handling
///
/// This widget is suitable for reuse across the app and for publishing
/// in UI utility packages.
class CustomButton extends StatelessWidget {
  /// Solid background color of the button.
  /// Ignored if [gradient] is provided.
  final Color? color;

  /// Gradient background of the button.
  /// If provided, [color] will be ignored.
  final Gradient? gradient;

  /// Height of the button.
  final double height;

  /// Width of the button.
  final double? width;

  /// Text style for the button label.
  final TextStyle? style;

  /// Color of the text.
  final Color? textColor;

  /// Whether the button is in loading state.
  /// If true, tap is disabled and loader is shown.
  final bool isLoading;

  /// Whether the button is enabled.
  /// If false, tap is disabled and opacity is reduced.
  final bool enabled;

  /// Margin outside the button.
  final EdgeInsetsGeometry? margin;

  /// Padding inside the button.
  final EdgeInsetsGeometry? padding;

  /// Border radius of the button.
  final double borderRadius;

  /// Optional border.
  final BorderSide? side;

  /// Optional shadow list.
  final List<BoxShadow>? shadow;

  /// Optional full decoration override.
  /// If provided, all other decoration properties are ignored.
  final Decoration? decoration;

  /// Button text.
  final String? text;

  /// Widget displayed before the text.
  final Widget? icon;

  /// Widget displayed after the text.
  final Widget? rightIcon;

  /// Called when the button is tapped.
  final VoidCallback? onTap;

  /// Color of the loading indicator.
  final Color? loaderColor;

  /// Size of the loading indicator.
  final double loaderSize;

  /// Alignment of content inside the button.
  final AlignmentGeometry alignment;

  const CustomButton({
    super.key,
    this.color,
    this.gradient,
    this.height = 48,
    this.width,
    this.style,
    this.textColor,
    this.isLoading = false,
    this.enabled = true,
    this.margin,
    this.padding,
    this.borderRadius = 8,
    this.side,
    this.shadow,
    this.decoration,
    this.text,
    this.icon,
    this.rightIcon,
    this.onTap,
    this.loaderColor,
    this.loaderSize = 22,
    this.alignment = Alignment.center,
  }) : assert(
         gradient == null || color == null,
         'You cannot provide both color and gradient at the same time.',
       ),
       assert(height > 0, 'Button height must be greater than 0.'),
       assert(loaderSize > 0, 'Loader size must be greater than 0.'),
       assert(
         decoration == null ||
             (color == null &&
                 gradient == null &&
                 shadow == null &&
                 side == null &&
                 borderRadius == 8),
         'If decoration is provided, do not provide color, gradient, shadow, side or borderRadius.',
       );

  bool get _isClickable => enabled && !isLoading && onTap != null;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Opacity(
      opacity: enabled ? 1.0 : 0.6,
      child: GestureDetector(
        onTap: _isClickable ? onTap : null,
        behavior: HitTestBehavior.opaque,
        child: Container(
          height: height,
          width: width,
          margin: margin,
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 12),
          alignment: alignment,
          decoration:
              decoration ??
              BoxDecoration(
                gradient: gradient,
                color: gradient == null ? color ?? Colors.transparent : null,
                borderRadius: BorderRadius.circular(borderRadius),
                border: side != null ? Border.fromBorderSide(side!) : null,
                boxShadow: shadow,
              ),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child:
                isLoading
                    ? SizedBox(
                      height: loaderSize,
                      width: loaderSize,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: loaderColor ?? Colors.white,
                      ),
                    )
                    : Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (icon != null) ...[icon!, const SizedBox(width: 6)],
                        if (text != null)
                          Flexible(
                            child: Text(
                              text!,
                              overflow: TextOverflow.ellipsis,
                              style:
                                  style ??
                                  theme.textTheme.bodyMedium?.copyWith(
                                    color: textColor ?? Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),
                        if (rightIcon != null) ...[
                          const SizedBox(width: 6),
                          rightIcon!,
                        ],
                      ],
                    ),
          ),
        ),
      ),
    );
  }
}
