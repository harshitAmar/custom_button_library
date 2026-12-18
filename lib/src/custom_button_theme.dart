import 'dart:ui' show lerpDouble;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Defines how pointer, tap, and gesture interactions are handled by buttons.
enum CustomButtonInteraction {
  /// Uses Material [InkWell] and [Ink] with ripple, splash, highlight,
  /// hover, and focus overlays.
  inkWell,

  /// Uses [GestureDetector] and [FocusableActionDetector] without Material
  /// ink ripple or splash effects.
  gestureDetector,
}

/// Comprehensive theme configuration for `custom_button_library`.
///
/// Add an instance to [ThemeData.extensions] to configure application-wide
/// defaults for all buttons, and override individual properties directly on
/// any button widget when needed.
///
/// When [CustomButtonTheme] is absent or individual properties are `null`,
/// buttons fall back to the active [ThemeData.colorScheme] and
/// [ThemeData.textTheme].
@immutable
class CustomButtonTheme extends ThemeExtension<CustomButtonTheme> {
  // Interaction
  final CustomButtonInteraction? interaction;
  final bool? enableFeedback;

  // Variant colors
  final Color? standardColor;
  final Color? standardForegroundColor;
  final Color? standardBorderColor;
  final Color? primaryColor;
  final Color? primaryForegroundColor;
  final Color? secondaryColor;
  final Color? secondaryForegroundColor;
  final Color? dangerColor;
  final Color? dangerForegroundColor;
  final Color? outlineColor;
  final Color? outlineBackgroundColor;
  final Color? outlineForegroundColor;
  final Gradient? gradient;
  final Color? gradientForegroundColor;

  // State-aware properties
  final WidgetStateProperty<Color?>? backgroundColor;
  final WidgetStateProperty<Color?>? foregroundColor;
  final WidgetStateProperty<Color?>? borderColor;
  final WidgetStateProperty<Color?>? stateOverlayColor;
  final WidgetStateProperty<MouseCursor?>? mouseCursor;

  // Disabled & loading state colors
  final Color? disabledBackgroundColor;
  final Color? disabledForegroundColor;
  final Color? disabledBorderColor;
  final Color? loadingBackgroundColor;
  final Color? loadingForegroundColor;
  final Color? loadingBorderColor;

  // Interaction overlay colors
  final Color? splashColor;
  final Color? highlightColor;
  final Color? hoverColor;
  final Color? focusColor;
  final Color? overlayColor;

  // Typography
  final TextStyle? textStyle;
  final TextOverflow? textOverflow;
  final TextAlign? textAlign;
  final int? maxLines;

  // Dimensions & spacing
  final double? height;
  final double? minHeight;
  final double? minWidth;
  final double? width;
  final double? borderRadius;
  final double? borderWidth;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? iconSize;
  final double? iconSpacing;
  final double? loaderSize;
  final double? loaderStrokeWidth;
  final Color? loaderColor;

  // Decoration & shape
  final BorderSide? borderSide;
  final ShapeBorder? shape;
  final List<BoxShadow>? shadow;
  final double? elevation;
  final Clip? clipBehavior;
  final Decoration? decoration;
  final Duration? animationDuration;

  const CustomButtonTheme({
    this.interaction,
    this.enableFeedback,
    this.standardColor,
    this.standardForegroundColor,
    this.standardBorderColor,
    this.primaryColor,
    this.primaryForegroundColor,
    this.secondaryColor,
    this.secondaryForegroundColor,
    this.dangerColor,
    this.dangerForegroundColor,
    this.outlineColor,
    this.outlineBackgroundColor,
    this.outlineForegroundColor,
    this.gradient,
    this.gradientForegroundColor,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.stateOverlayColor,
    this.mouseCursor,
    this.disabledBackgroundColor,
    this.disabledForegroundColor,
    this.disabledBorderColor,
    this.loadingBackgroundColor,
    this.loadingForegroundColor,
    this.loadingBorderColor,
    this.splashColor,
    this.highlightColor,
    this.hoverColor,
    this.focusColor,
    this.overlayColor,
    this.textStyle,
    this.textOverflow,
    this.textAlign,
    this.maxLines,
    this.height,
    this.minHeight,
    this.minWidth,
    this.width,
    this.borderRadius,
    this.borderWidth,
    this.padding,
    this.margin,
    this.iconSize,
    this.iconSpacing,
    this.loaderSize,
    this.loaderStrokeWidth,
    this.loaderColor,
    this.borderSide,
    this.shape,
    this.shadow,
    this.elevation,
    this.clipBehavior,
    this.decoration,
    this.animationDuration,
  });

  /// Convenience helper to read [CustomButtonTheme] from [BuildContext].
  static CustomButtonTheme? of(BuildContext context) {
    return Theme.of(context).extension<CustomButtonTheme>();
  }

  @override
  CustomButtonTheme copyWith({
    CustomButtonInteraction? interaction,
    bool? enableFeedback,
    Color? standardColor,
    Color? standardForegroundColor,
    Color? standardBorderColor,
    Color? primaryColor,
    Color? primaryForegroundColor,
    Color? secondaryColor,
    Color? secondaryForegroundColor,
    Color? dangerColor,
    Color? dangerForegroundColor,
    Color? outlineColor,
    Color? outlineBackgroundColor,
    Color? outlineForegroundColor,
    Gradient? gradient,
    Color? gradientForegroundColor,
    WidgetStateProperty<Color?>? backgroundColor,
    WidgetStateProperty<Color?>? foregroundColor,
    WidgetStateProperty<Color?>? borderColor,
    WidgetStateProperty<Color?>? stateOverlayColor,
    WidgetStateProperty<MouseCursor?>? mouseCursor,
    Color? disabledBackgroundColor,
    Color? disabledForegroundColor,
    Color? disabledBorderColor,
    Color? loadingBackgroundColor,
    Color? loadingForegroundColor,
    Color? loadingBorderColor,
    Color? splashColor,
    Color? highlightColor,
    Color? hoverColor,
    Color? focusColor,
    Color? overlayColor,
    TextStyle? textStyle,
    TextOverflow? textOverflow,
    TextAlign? textAlign,
    int? maxLines,
    double? height,
    double? minHeight,
    double? minWidth,
    double? width,
    double? borderRadius,
    double? borderWidth,
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? margin,
    double? iconSize,
    double? iconSpacing,
    double? loaderSize,
    double? loaderStrokeWidth,
    Color? loaderColor,
    BorderSide? borderSide,
    ShapeBorder? shape,
    List<BoxShadow>? shadow,
    double? elevation,
    Clip? clipBehavior,
    Decoration? decoration,
    Duration? animationDuration,
  }) {
    return CustomButtonTheme(
      interaction: interaction ?? this.interaction,
      enableFeedback: enableFeedback ?? this.enableFeedback,
      standardColor: standardColor ?? this.standardColor,
      standardForegroundColor:
          standardForegroundColor ?? this.standardForegroundColor,
      standardBorderColor: standardBorderColor ?? this.standardBorderColor,
      primaryColor: primaryColor ?? this.primaryColor,
      primaryForegroundColor:
          primaryForegroundColor ?? this.primaryForegroundColor,
      secondaryColor: secondaryColor ?? this.secondaryColor,
      secondaryForegroundColor:
          secondaryForegroundColor ?? this.secondaryForegroundColor,
      dangerColor: dangerColor ?? this.dangerColor,
      dangerForegroundColor:
          dangerForegroundColor ?? this.dangerForegroundColor,
      outlineColor: outlineColor ?? this.outlineColor,
      outlineBackgroundColor:
          outlineBackgroundColor ?? this.outlineBackgroundColor,
      outlineForegroundColor:
          outlineForegroundColor ?? this.outlineForegroundColor,
      gradient: gradient ?? this.gradient,
      gradientForegroundColor:
          gradientForegroundColor ?? this.gradientForegroundColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      borderColor: borderColor ?? this.borderColor,
      stateOverlayColor: stateOverlayColor ?? this.stateOverlayColor,
      mouseCursor: mouseCursor ?? this.mouseCursor,
      disabledBackgroundColor:
          disabledBackgroundColor ?? this.disabledBackgroundColor,
      disabledForegroundColor:
          disabledForegroundColor ?? this.disabledForegroundColor,
      disabledBorderColor: disabledBorderColor ?? this.disabledBorderColor,
      loadingBackgroundColor:
          loadingBackgroundColor ?? this.loadingBackgroundColor,
      loadingForegroundColor:
          loadingForegroundColor ?? this.loadingForegroundColor,
      loadingBorderColor: loadingBorderColor ?? this.loadingBorderColor,
      splashColor: splashColor ?? this.splashColor,
      highlightColor: highlightColor ?? this.highlightColor,
      hoverColor: hoverColor ?? this.hoverColor,
      focusColor: focusColor ?? this.focusColor,
      overlayColor: overlayColor ?? this.overlayColor,
      textStyle: textStyle ?? this.textStyle,
      textOverflow: textOverflow ?? this.textOverflow,
      textAlign: textAlign ?? this.textAlign,
      maxLines: maxLines ?? this.maxLines,
      height: height ?? this.height,
      minHeight: minHeight ?? this.minHeight,
      minWidth: minWidth ?? this.minWidth,
      width: width ?? this.width,
      borderRadius: borderRadius ?? this.borderRadius,
      borderWidth: borderWidth ?? this.borderWidth,
      padding: padding ?? this.padding,
      margin: margin ?? this.margin,
      iconSize: iconSize ?? this.iconSize,
      iconSpacing: iconSpacing ?? this.iconSpacing,
      loaderSize: loaderSize ?? this.loaderSize,
      loaderStrokeWidth: loaderStrokeWidth ?? this.loaderStrokeWidth,
      loaderColor: loaderColor ?? this.loaderColor,
      borderSide: borderSide ?? this.borderSide,
      shape: shape ?? this.shape,
      shadow: shadow ?? this.shadow,
      elevation: elevation ?? this.elevation,
      clipBehavior: clipBehavior ?? this.clipBehavior,
      decoration: decoration ?? this.decoration,
      animationDuration: animationDuration ?? this.animationDuration,
    );
  }

  @override
  CustomButtonTheme lerp(ThemeExtension<CustomButtonTheme>? other, double t) {
    if (other is! CustomButtonTheme) return this;
    return CustomButtonTheme(
      interaction: t < 0.5 ? interaction : other.interaction,
      enableFeedback: t < 0.5 ? enableFeedback : other.enableFeedback,
      standardColor: Color.lerp(standardColor, other.standardColor, t),
      standardForegroundColor: Color.lerp(
        standardForegroundColor,
        other.standardForegroundColor,
        t,
      ),
      standardBorderColor: Color.lerp(
        standardBorderColor,
        other.standardBorderColor,
        t,
      ),
      primaryColor: Color.lerp(primaryColor, other.primaryColor, t),
      primaryForegroundColor: Color.lerp(
        primaryForegroundColor,
        other.primaryForegroundColor,
        t,
      ),
      secondaryColor: Color.lerp(secondaryColor, other.secondaryColor, t),
      secondaryForegroundColor: Color.lerp(
        secondaryForegroundColor,
        other.secondaryForegroundColor,
        t,
      ),
      dangerColor: Color.lerp(dangerColor, other.dangerColor, t),
      dangerForegroundColor: Color.lerp(
        dangerForegroundColor,
        other.dangerForegroundColor,
        t,
      ),
      outlineColor: Color.lerp(outlineColor, other.outlineColor, t),
      outlineBackgroundColor: Color.lerp(
        outlineBackgroundColor,
        other.outlineBackgroundColor,
        t,
      ),
      outlineForegroundColor: Color.lerp(
        outlineForegroundColor,
        other.outlineForegroundColor,
        t,
      ),
      gradient: Gradient.lerp(gradient, other.gradient, t),
      gradientForegroundColor: Color.lerp(
        gradientForegroundColor,
        other.gradientForegroundColor,
        t,
      ),
      backgroundColor: WidgetStateProperty.lerp<Color?>(
        backgroundColor,
        other.backgroundColor,
        t,
        Color.lerp,
      ),
      foregroundColor: WidgetStateProperty.lerp<Color?>(
        foregroundColor,
        other.foregroundColor,
        t,
        Color.lerp,
      ),
      borderColor: WidgetStateProperty.lerp<Color?>(
        borderColor,
        other.borderColor,
        t,
        Color.lerp,
      ),
      stateOverlayColor: WidgetStateProperty.lerp<Color?>(
        stateOverlayColor,
        other.stateOverlayColor,
        t,
        Color.lerp,
      ),
      mouseCursor: t < 0.5 ? mouseCursor : other.mouseCursor,
      disabledBackgroundColor: Color.lerp(
        disabledBackgroundColor,
        other.disabledBackgroundColor,
        t,
      ),
      disabledForegroundColor: Color.lerp(
        disabledForegroundColor,
        other.disabledForegroundColor,
        t,
      ),
      disabledBorderColor: Color.lerp(
        disabledBorderColor,
        other.disabledBorderColor,
        t,
      ),
      loadingBackgroundColor: Color.lerp(
        loadingBackgroundColor,
        other.loadingBackgroundColor,
        t,
      ),
      loadingForegroundColor: Color.lerp(
        loadingForegroundColor,
        other.loadingForegroundColor,
        t,
      ),
      loadingBorderColor: Color.lerp(
        loadingBorderColor,
        other.loadingBorderColor,
        t,
      ),
      splashColor: Color.lerp(splashColor, other.splashColor, t),
      highlightColor: Color.lerp(highlightColor, other.highlightColor, t),
      hoverColor: Color.lerp(hoverColor, other.hoverColor, t),
      focusColor: Color.lerp(focusColor, other.focusColor, t),
      overlayColor: Color.lerp(overlayColor, other.overlayColor, t),
      textStyle: TextStyle.lerp(textStyle, other.textStyle, t),
      textOverflow: t < 0.5 ? textOverflow : other.textOverflow,
      textAlign: t < 0.5 ? textAlign : other.textAlign,
      maxLines: t < 0.5 ? maxLines : other.maxLines,
      height: _lerpDouble(height, other.height, t),
      minHeight: _lerpDouble(minHeight, other.minHeight, t),
      minWidth: _lerpDouble(minWidth, other.minWidth, t),
      width: _lerpDouble(width, other.width, t),
      borderRadius: _lerpDouble(borderRadius, other.borderRadius, t),
      borderWidth: _lerpDouble(borderWidth, other.borderWidth, t),
      padding: EdgeInsetsGeometry.lerp(padding, other.padding, t),
      margin: EdgeInsetsGeometry.lerp(margin, other.margin, t),
      iconSize: _lerpDouble(iconSize, other.iconSize, t),
      iconSpacing: _lerpDouble(iconSpacing, other.iconSpacing, t),
      loaderSize: _lerpDouble(loaderSize, other.loaderSize, t),
      loaderStrokeWidth: _lerpDouble(
        loaderStrokeWidth,
        other.loaderStrokeWidth,
        t,
      ),
      loaderColor: Color.lerp(loaderColor, other.loaderColor, t),
      borderSide: _lerpBorderSide(borderSide, other.borderSide, t),
      shape: ShapeBorder.lerp(shape, other.shape, t),
      shadow: BoxShadow.lerpList(shadow, other.shadow, t),
      elevation: _lerpDouble(elevation, other.elevation, t),
      clipBehavior: t < 0.5 ? clipBehavior : other.clipBehavior,
      decoration: Decoration.lerp(decoration, other.decoration, t),
      animationDuration: _lerpDuration(
        animationDuration,
        other.animationDuration,
        t,
      ),
    );
  }

  static double? _lerpDouble(double? a, double? b, double t) {
    if (a == null && b == null) return null;
    if (a == null || b == null) return t < 0.5 ? a : b;
    return lerpDouble(a, b, t);
  }

  static BorderSide? _lerpBorderSide(BorderSide? a, BorderSide? b, double t) {
    if (a == null && b == null) return null;
    return BorderSide.lerp(a ?? BorderSide.none, b ?? BorderSide.none, t);
  }

  static Duration? _lerpDuration(Duration? a, Duration? b, double t) {
    if (a == null && b == null) return null;
    if (a == null || b == null) return t < 0.5 ? a : b;
    return Duration(
      microseconds:
          (a.inMicroseconds + (b.inMicroseconds - a.inMicroseconds) * t)
              .round(),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CustomButtonTheme &&
        other.interaction == interaction &&
        other.enableFeedback == enableFeedback &&
        other.standardColor == standardColor &&
        other.standardForegroundColor == standardForegroundColor &&
        other.standardBorderColor == standardBorderColor &&
        other.primaryColor == primaryColor &&
        other.primaryForegroundColor == primaryForegroundColor &&
        other.secondaryColor == secondaryColor &&
        other.secondaryForegroundColor == secondaryForegroundColor &&
        other.dangerColor == dangerColor &&
        other.dangerForegroundColor == dangerForegroundColor &&
        other.outlineColor == outlineColor &&
        other.outlineBackgroundColor == outlineBackgroundColor &&
        other.outlineForegroundColor == outlineForegroundColor &&
        other.gradient == gradient &&
        other.gradientForegroundColor == gradientForegroundColor &&
        other.backgroundColor == backgroundColor &&
        other.foregroundColor == foregroundColor &&
        other.borderColor == borderColor &&
        other.stateOverlayColor == stateOverlayColor &&
        other.mouseCursor == mouseCursor &&
        other.disabledBackgroundColor == disabledBackgroundColor &&
        other.disabledForegroundColor == disabledForegroundColor &&
        other.disabledBorderColor == disabledBorderColor &&
        other.loadingBackgroundColor == loadingBackgroundColor &&
        other.loadingForegroundColor == loadingForegroundColor &&
        other.loadingBorderColor == loadingBorderColor &&
        other.splashColor == splashColor &&
        other.highlightColor == highlightColor &&
        other.hoverColor == hoverColor &&
        other.focusColor == focusColor &&
        other.overlayColor == overlayColor &&
        other.textStyle == textStyle &&
        other.textOverflow == textOverflow &&
        other.textAlign == textAlign &&
        other.maxLines == maxLines &&
        other.height == height &&
        other.minHeight == minHeight &&
        other.minWidth == minWidth &&
        other.width == width &&
        other.borderRadius == borderRadius &&
        other.borderWidth == borderWidth &&
        other.padding == padding &&
        other.margin == margin &&
        other.iconSize == iconSize &&
        other.iconSpacing == iconSpacing &&
        other.loaderSize == loaderSize &&
        other.loaderStrokeWidth == loaderStrokeWidth &&
        other.loaderColor == loaderColor &&
        other.borderSide == borderSide &&
        other.shape == shape &&
        listEquals(other.shadow, shadow) &&
        other.elevation == elevation &&
        other.clipBehavior == clipBehavior &&
        other.decoration == decoration &&
        other.animationDuration == animationDuration;
  }

  @override
  int get hashCode => Object.hashAll([
    interaction,
    enableFeedback,
    standardColor,
    standardForegroundColor,
    standardBorderColor,
    primaryColor,
    primaryForegroundColor,
    secondaryColor,
    secondaryForegroundColor,
    dangerColor,
    dangerForegroundColor,
    outlineColor,
    outlineBackgroundColor,
    outlineForegroundColor,
    gradient,
    gradientForegroundColor,
    backgroundColor,
    foregroundColor,
    borderColor,
    stateOverlayColor,
    mouseCursor,
    disabledBackgroundColor,
    disabledForegroundColor,
    disabledBorderColor,
    loadingBackgroundColor,
    loadingForegroundColor,
    loadingBorderColor,
    splashColor,
    highlightColor,
    hoverColor,
    focusColor,
    overlayColor,
    textStyle,
    textOverflow,
    textAlign,
    maxLines,
    height,
    minHeight,
    minWidth,
    width,
    borderRadius,
    borderWidth,
    padding,
    margin,
    iconSize,
    iconSpacing,
    loaderSize,
    loaderStrokeWidth,
    loaderColor,
    borderSide,
    shape,
    shadow == null ? null : Object.hashAll(shadow!),
    elevation,
    clipBehavior,
    decoration,
    animationDuration,
  ]);
}
