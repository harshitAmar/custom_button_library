import 'package:flutter/material.dart';

/// Theme configuration for custom_button_library.
///
/// Add it to [ThemeData.extensions] and override individual values as needed.
@immutable
class CustomButtonTheme extends ThemeExtension<CustomButtonTheme> {
  final Color? primaryColor;
  final Color? primaryForegroundColor;
  final Color? dangerColor;
  final Color? dangerForegroundColor;
  final Color? outlineColor;
  final Color? outlineForegroundColor;
  final Color? gradientForegroundColor;
  final Color? disabledBackgroundColor;
  final Color? disabledForegroundColor;
  final Color? loaderColor;
  final Color? overlayColor;
  final TextStyle? textStyle;
  final double? height;
  final double? borderRadius;
  final double? loaderSize;
  final double? iconSpacing;
  final EdgeInsetsGeometry? padding;
  final List<BoxShadow>? shadow;

  const CustomButtonTheme({
    this.primaryColor,
    this.primaryForegroundColor,
    this.dangerColor,
    this.dangerForegroundColor,
    this.outlineColor,
    this.outlineForegroundColor,
    this.gradientForegroundColor,
    this.disabledBackgroundColor,
    this.disabledForegroundColor,
    this.loaderColor,
    this.overlayColor,
    this.textStyle,
    this.height,
    this.borderRadius,
    this.loaderSize,
    this.iconSpacing,
    this.padding,
    this.shadow,
  });

  @override
  CustomButtonTheme copyWith({
    Color? primaryColor, Color? primaryForegroundColor,
    Color? dangerColor, Color? dangerForegroundColor,
    Color? outlineColor, Color? outlineForegroundColor,
    Color? gradientForegroundColor, Color? disabledBackgroundColor,
    Color? disabledForegroundColor, Color? loaderColor, Color? overlayColor,
    TextStyle? textStyle, double? height, double? borderRadius,
    double? loaderSize, double? iconSpacing, EdgeInsetsGeometry? padding,
    List<BoxShadow>? shadow,
  }) => CustomButtonTheme(
    primaryColor: primaryColor ?? this.primaryColor,
    primaryForegroundColor: primaryForegroundColor ?? this.primaryForegroundColor,
    dangerColor: dangerColor ?? this.dangerColor,
    dangerForegroundColor: dangerForegroundColor ?? this.dangerForegroundColor,
    outlineColor: outlineColor ?? this.outlineColor,
    outlineForegroundColor: outlineForegroundColor ?? this.outlineForegroundColor,
    gradientForegroundColor: gradientForegroundColor ?? this.gradientForegroundColor,
    disabledBackgroundColor: disabledBackgroundColor ?? this.disabledBackgroundColor,
    disabledForegroundColor: disabledForegroundColor ?? this.disabledForegroundColor,
    loaderColor: loaderColor ?? this.loaderColor,
    overlayColor: overlayColor ?? this.overlayColor,
    textStyle: textStyle ?? this.textStyle,
    height: height ?? this.height,
    borderRadius: borderRadius ?? this.borderRadius,
    loaderSize: loaderSize ?? this.loaderSize,
    iconSpacing: iconSpacing ?? this.iconSpacing,
    padding: padding ?? this.padding,
    shadow: shadow ?? this.shadow,
  );

  @override
  CustomButtonTheme lerp(ThemeExtension<CustomButtonTheme>? other, double t) {
    if (other is! CustomButtonTheme) return this;
    return CustomButtonTheme(
      primaryColor: Color.lerp(primaryColor, other.primaryColor, t),
      primaryForegroundColor: Color.lerp(primaryForegroundColor, other.primaryForegroundColor, t),
      dangerColor: Color.lerp(dangerColor, other.dangerColor, t),
      dangerForegroundColor: Color.lerp(dangerForegroundColor, other.dangerForegroundColor, t),
      outlineColor: Color.lerp(outlineColor, other.outlineColor, t),
      outlineForegroundColor: Color.lerp(outlineForegroundColor, other.outlineForegroundColor, t),
      gradientForegroundColor: Color.lerp(gradientForegroundColor, other.gradientForegroundColor, t),
      disabledBackgroundColor: Color.lerp(disabledBackgroundColor, other.disabledBackgroundColor, t),
      disabledForegroundColor: Color.lerp(disabledForegroundColor, other.disabledForegroundColor, t),
      loaderColor: Color.lerp(loaderColor, other.loaderColor, t),
      overlayColor: Color.lerp(overlayColor, other.overlayColor, t),
      textStyle: TextStyle.lerp(textStyle, other.textStyle, t),
      height: _lerpDouble(height, other.height, t),
      borderRadius: _lerpDouble(borderRadius, other.borderRadius, t),
      loaderSize: _lerpDouble(loaderSize, other.loaderSize, t),
      iconSpacing: _lerpDouble(iconSpacing, other.iconSpacing, t),
      padding: t < .5 ? padding : other.padding,
      shadow: t < .5 ? shadow : other.shadow,
    );
  }

  static double? _lerpDouble(double? a, double? b, double t) {
    if (a == null && b == null) return null;
    return (a ?? b!) + ((b ?? a!) - (a ?? b!)) * t;
  }
}
