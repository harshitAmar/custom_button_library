import 'package:flutter/material.dart';

import 'custom_button_theme.dart';

/// Visual variant presets for [CustomButton].
enum CustomButtonVariant {
  standard,
  primary,
  danger,
  outline,
  gradient,
  secondary,
}

/// A theme-aware, accessible button engine supporting multiple visual variants,
/// configurable interaction mechanisms ([CustomButtonInteraction.inkWell] and
/// [CustomButtonInteraction.gestureDetector]), full gesture callbacks, loading
/// and disabled states, icons, and custom content.
///
/// Explicit widget arguments take precedence over [CustomButtonTheme], which in
/// turn falls back to the active [ThemeData.colorScheme] and [ThemeData.textTheme].
class CustomButton extends StatefulWidget {
  final Color? color;
  final Gradient? gradient;
  final double? height;
  final double? minHeight;
  final double? width;
  final double? minWidth;
  final TextStyle? style;
  final Color? textColor;
  final bool isLoading;
  final bool enabled;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final Color? borderColor;
  final double? borderWidth;
  final BorderSide? side;
  final ShapeBorder? shape;
  final List<BoxShadow>? shadow;
  final double? elevation;
  final Decoration? decoration;
  final String? text;
  final Widget? child;
  final Widget? icon;
  final Widget? rightIcon;
  final GestureTapCallback? onTap;
  final GestureTapDownCallback? onTapDown;
  final GestureTapUpCallback? onTapUp;
  final GestureTapCancelCallback? onTapCancel;
  final GestureLongPressCallback? onLongPress;
  final GestureTapCallback? onDoubleTap;

  /// Callback invoked on secondary pointer tap (for example, right-click on
  /// desktop or web).
  ///
  /// Platform note: On touch-only mobile devices without a mouse, trackpad, or
  /// stylus, secondary-button pointer events are generally not dispatched by
  /// the OS. On Flutter web, the host page may also display the browser context
  /// menu unless suppressed by the application.
  final GestureTapCallback? onSecondaryTap;

  final CustomButtonInteraction? interaction;
  final MouseCursor? mouseCursor;
  final FocusNode? focusNode;
  final bool autofocus;
  final ValueChanged<bool>? onFocusChange;
  final ValueChanged<bool>? onHover;
  final Color? splashColor;
  final Color? highlightColor;
  final Color? hoverColor;
  final Color? focusColor;
  final WidgetStateProperty<Color?>? overlayColor;
  final bool? enableFeedback;
  final Color? loaderColor;
  final double? loaderSize;
  final double? loaderStrokeWidth;
  final Widget? loader;
  final AlignmentGeometry alignment;
  final double? iconSize;
  final double? iconSpacing;
  final CustomButtonVariant variant;
  final String? semanticLabel;
  final bool excludeFromSemantics;
  final String? tooltip;
  final bool expand;
  final Clip? clipBehavior;
  final Duration? animationDuration;
  final TextAlign? textAlign;
  final TextOverflow? textOverflow;
  final int? maxLines;

  const CustomButton({
    super.key,
    this.color,
    this.gradient,
    this.height,
    this.minHeight,
    this.width,
    this.minWidth,
    this.style,
    this.textColor,
    this.isLoading = false,
    this.enabled = true,
    this.margin,
    this.padding,
    this.borderRadius,
    this.borderColor,
    this.borderWidth,
    this.side,
    this.shape,
    this.shadow,
    this.elevation,
    this.decoration,
    this.text,
    this.child,
    this.icon,
    this.rightIcon,
    this.onTap,
    this.onTapDown,
    this.onTapUp,
    this.onTapCancel,
    this.onLongPress,
    this.onDoubleTap,
    this.onSecondaryTap,
    this.interaction,
    this.mouseCursor,
    this.focusNode,
    this.autofocus = false,
    this.onFocusChange,
    this.onHover,
    this.splashColor,
    this.highlightColor,
    this.hoverColor,
    this.focusColor,
    this.overlayColor,
    this.enableFeedback,
    this.loaderColor,
    this.loaderSize,
    this.loaderStrokeWidth,
    this.loader,
    this.alignment = Alignment.center,
    this.iconSize,
    this.iconSpacing,
    this.variant = CustomButtonVariant.standard,
    this.semanticLabel,
    this.excludeFromSemantics = false,
    this.tooltip,
    this.expand = false,
    this.clipBehavior,
    this.animationDuration,
    this.textAlign,
    this.textOverflow,
    this.maxLines,
  }) : assert(
         gradient == null || color == null,
         'Provide either color or gradient, not both.',
       ),
       assert(height == null || height > 0, 'Height must be greater than 0.'),
       assert(
         minHeight == null || minHeight >= 0,
         'Min height must be non-negative.',
       ),
       assert(width == null || width >= 0, 'Width must be non-negative.'),
       assert(
         minWidth == null || minWidth >= 0,
         'Min width must be non-negative.',
       ),
       assert(
         loaderSize == null || loaderSize > 0,
         'Loader size must be greater than 0.',
       ),
       assert(
         loaderStrokeWidth == null || loaderStrokeWidth > 0,
         'Loader stroke width must be greater than 0.',
       ),
       assert(
         borderWidth == null || borderWidth >= 0,
         'Border width must be non-negative.',
       ),
       assert(
         child == null || (text == null && icon == null && rightIcon == null),
         'Use child alone; do not combine it with text or icons.',
       );

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool _isHovered = false;
  bool _isPressed = false;
  bool _isFocused = false;

  bool get _hasPrimaryGesture =>
      widget.onTap != null ||
      widget.onTapDown != null ||
      widget.onTapUp != null ||
      widget.onTapCancel != null ||
      widget.onLongPress != null ||
      widget.onDoubleTap != null;

  bool get _hasAnyCallback =>
      _hasPrimaryGesture || widget.onSecondaryTap != null;

  bool get _isDisabled =>
      !widget.enabled || (!widget.isLoading && !_hasAnyCallback);

  bool get _isInteractive =>
      widget.enabled && !widget.isLoading && _hasAnyCallback;

  @override
  void didUpdateWidget(covariant CustomButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_isInteractive && (_isHovered || _isPressed || _isFocused)) {
      _isHovered = false;
      _isPressed = false;
      if (_isDisabled) {
        _isFocused = false;
      }
    }
  }

  void _handleHighlightChanged(bool pressed) {
    if (_isPressed != pressed) {
      setState(() => _isPressed = pressed);
    }
  }

  void _handleHoverChanged(bool hovered) {
    if (_isHovered != hovered) {
      setState(() => _isHovered = hovered);
    }
    widget.onHover?.call(hovered);
  }

  void _handleFocusChanged(bool focused) {
    if (_isFocused != focused) {
      setState(() => _isFocused = focused);
    }
    widget.onFocusChange?.call(focused);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final custom = CustomButtonTheme.of(context);
    final scheme = theme.colorScheme;

    final interaction =
        widget.interaction ??
        custom?.interaction ??
        CustomButtonInteraction.inkWell;
    final isDisabled = _isDisabled;
    final isInteractive = _isInteractive;

    final states = <WidgetState>{
      if (isDisabled) WidgetState.disabled,
      if (isInteractive && _isPressed) WidgetState.pressed,
      if (isInteractive && _isHovered) WidgetState.hovered,
      if (isInteractive && _isFocused) WidgetState.focused,
    };

    // 1. Resolve variant base colors.
    final Color baseVariantBg = switch (widget.variant) {
      CustomButtonVariant.primary => custom?.primaryColor ?? scheme.primary,
      CustomButtonVariant.secondary =>
        custom?.secondaryColor ?? scheme.secondary,
      CustomButtonVariant.danger => custom?.dangerColor ?? scheme.error,
      CustomButtonVariant.outline =>
        custom?.outlineBackgroundColor ?? Colors.transparent,
      CustomButtonVariant.gradient => Colors.transparent,
      CustomButtonVariant.standard =>
        custom?.standardColor ?? Colors.transparent,
    };

    final Color baseVariantFg = switch (widget.variant) {
      CustomButtonVariant.primary =>
        custom?.primaryForegroundColor ?? scheme.onPrimary,
      CustomButtonVariant.secondary =>
        custom?.secondaryForegroundColor ?? scheme.onSecondary,
      CustomButtonVariant.danger =>
        custom?.dangerForegroundColor ?? scheme.onError,
      CustomButtonVariant.outline =>
        custom?.outlineForegroundColor ?? scheme.primary,
      CustomButtonVariant.gradient =>
        custom?.gradientForegroundColor ?? scheme.onPrimary,
      CustomButtonVariant.standard =>
        custom?.standardForegroundColor ?? scheme.onSurface,
    };

    final Color? baseVariantBorder = switch (widget.variant) {
      CustomButtonVariant.outline => custom?.outlineColor ?? scheme.primary,
      CustomButtonVariant.standard => custom?.standardBorderColor,
      _ => null,
    };

    final resolvedStateBg =
        widget.color == null ? custom?.backgroundColor?.resolve(states) : null;
    final resolvedStateFg =
        widget.textColor == null
            ? custom?.foregroundColor?.resolve(states)
            : null;
    final resolvedStateBorder =
        widget.borderColor == null
            ? custom?.borderColor?.resolve(states)
            : null;

    final Color baseBg = widget.color ?? resolvedStateBg ?? baseVariantBg;
    final baseFg = widget.textColor ?? resolvedStateFg ?? baseVariantFg;
    final baseBorderColor =
        widget.borderColor ?? resolvedStateBorder ?? baseVariantBorder;

    // 2. Resolve gradient.
    final Gradient? activeGradient = switch (widget.variant) {
      CustomButtonVariant.gradient =>
        widget.gradient ??
            custom?.gradient ??
            LinearGradient(colors: [scheme.primary, scheme.secondary]),
      _ => widget.gradient,
    };
    final Gradient? effectiveGradient = isDisabled ? null : activeGradient;

    // 3. Apply disabled & loading states cleanly.
    final bool isSurfaceTransparentByDefault =
        widget.variant == CustomButtonVariant.outline ||
        widget.variant == CustomButtonVariant.standard;

    late final Color effectiveBackgroundColor;
    if (isDisabled) {
      if (resolvedStateBg != null) {
        effectiveBackgroundColor = resolvedStateBg;
      } else if (isSurfaceTransparentByDefault && widget.color == null) {
        effectiveBackgroundColor = Colors.transparent;
      } else {
        effectiveBackgroundColor =
            custom?.disabledBackgroundColor ??
            scheme.onSurface.withValues(alpha: 0.12);
      }
    } else if (widget.isLoading) {
      effectiveBackgroundColor = custom?.loadingBackgroundColor ?? baseBg;
    } else {
      effectiveBackgroundColor = baseBg;
    }

    final Color effectiveForegroundColor;
    if (isDisabled) {
      effectiveForegroundColor =
          resolvedStateFg ??
          custom?.disabledForegroundColor ??
          scheme.onSurface.withValues(alpha: 0.38);
    } else if (widget.isLoading) {
      effectiveForegroundColor = custom?.loadingForegroundColor ?? baseFg;
    } else {
      effectiveForegroundColor = baseFg;
    }

    final Color? effectiveBorderColor;
    if (isDisabled) {
      if (baseBorderColor != null ||
          widget.side != null ||
          custom?.borderSide != null) {
        effectiveBorderColor =
            resolvedStateBorder ??
            custom?.disabledBorderColor ??
            scheme.onSurface.withValues(alpha: 0.12);
      } else {
        effectiveBorderColor = null;
      }
    } else if (widget.isLoading) {
      effectiveBorderColor = custom?.loadingBorderColor ?? baseBorderColor;
    } else {
      effectiveBorderColor = baseBorderColor;
    }

    // 4. Resolve border, shape, and radius.
    final double effectiveRadius =
        widget.borderRadius ?? custom?.borderRadius ?? 8.0;
    final double effectiveBorderWidth =
        widget.borderWidth ?? custom?.borderWidth ?? 1.0;

    final BorderSide? rawSide = widget.side ?? custom?.borderSide;
    final BorderSide effectiveSide;
    if (rawSide != null) {
      if (rawSide.style == BorderStyle.none) {
        effectiveSide = BorderSide.none;
      } else if (isDisabled) {
        effectiveSide = rawSide.copyWith(
          color:
              effectiveBorderColor ?? scheme.onSurface.withValues(alpha: 0.12),
          width: widget.borderWidth ?? rawSide.width,
        );
      } else if (widget.borderColor != null ||
          widget.isLoading && custom?.loadingBorderColor != null) {
        effectiveSide = rawSide.copyWith(
          color: effectiveBorderColor ?? rawSide.color,
          width: widget.borderWidth ?? rawSide.width,
        );
      } else {
        effectiveSide =
            widget.borderWidth != null
                ? rawSide.copyWith(width: widget.borderWidth)
                : rawSide;
      }
    } else if (effectiveBorderColor != null) {
      effectiveSide = BorderSide(
        color: effectiveBorderColor,
        width: effectiveBorderWidth,
      );
    } else {
      effectiveSide = BorderSide.none;
    }

    final ShapeBorder? configuredShape = widget.shape ?? custom?.shape;
    final ShapeBorder clipAndMaterialShape;
    if (configuredShape != null) {
      if (configuredShape is OutlinedBorder) {
        clipAndMaterialShape = configuredShape.copyWith(side: BorderSide.none);
      } else {
        clipAndMaterialShape = configuredShape;
      }
    } else {
      clipAndMaterialShape = RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(effectiveRadius),
      );
    }

    // 5. Resolve dimensions & spacing.
    final double? explicitHeight = widget.height ?? custom?.height;
    final double? minHeight = widget.minHeight ?? custom?.minHeight;
    final double? effectiveHeight =
        explicitHeight ?? (minHeight == null ? 48.0 : null);
    final double? effectiveWidth =
        widget.width ??
        custom?.width ??
        (widget.expand ? double.infinity : null);
    final double? effectiveMinWidth = widget.minWidth ?? custom?.minWidth;

    final EdgeInsetsGeometry effectivePadding =
        widget.padding ??
        custom?.padding ??
        const EdgeInsets.symmetric(horizontal: 16, vertical: 10);
    final EdgeInsetsGeometry? effectiveMargin = widget.margin ?? custom?.margin;
    final double effectiveIconSpacing =
        widget.iconSpacing ?? custom?.iconSpacing ?? 8.0;
    final double? effectiveIconSize = widget.iconSize ?? custom?.iconSize;

    // 6. Resolve typography & loader.
    final TextStyle effectiveTextStyle = (widget.style ??
            custom?.textStyle ??
            theme.textTheme.labelLarge ??
            const TextStyle())
        .copyWith(color: effectiveForegroundColor);
    final TextOverflow effectiveTextOverflow =
        widget.textOverflow ?? custom?.textOverflow ?? TextOverflow.ellipsis;
    final TextAlign effectiveTextAlign =
        widget.textAlign ?? custom?.textAlign ?? TextAlign.center;
    final int effectiveMaxLines = widget.maxLines ?? custom?.maxLines ?? 1;

    final double effectiveLoaderSize =
        widget.loaderSize ?? custom?.loaderSize ?? 22.0;
    final double effectiveLoaderStrokeWidth =
        widget.loaderStrokeWidth ?? custom?.loaderStrokeWidth ?? 2.0;
    final Color effectiveLoaderColor =
        widget.loaderColor ?? custom?.loaderColor ?? effectiveForegroundColor;

    final Duration effectiveAnimationDuration =
        widget.animationDuration ??
        custom?.animationDuration ??
        const Duration(milliseconds: 180);
    final Clip effectiveClipBehavior =
        widget.clipBehavior ?? custom?.clipBehavior ?? Clip.antiAlias;
    final double effectiveElevation =
        isDisabled ? 0.0 : (widget.elevation ?? custom?.elevation ?? 0.0);

    // 7. Resolve interaction overlays & mouse cursor.
    final WidgetStateProperty<Color?>? effectiveOverlayColor =
        widget.overlayColor ??
        custom?.stateOverlayColor ??
        (custom?.overlayColor != null
            ? WidgetStatePropertyAll<Color?>(custom!.overlayColor)
            : null);

    final MouseCursor effectiveMouseCursor =
        widget.mouseCursor ??
        custom?.mouseCursor?.resolve(states) ??
        (isInteractive ? SystemMouseCursors.click : SystemMouseCursors.basic);

    final bool effectiveEnableFeedback =
        widget.enableFeedback ?? custom?.enableFeedback ?? true;

    // 8. Resolve decoration & shadows (separating shadows so clipping never clips them).
    final Decoration? customDecoration =
        widget.decoration ?? custom?.decoration;
    List<BoxShadow>? effectiveShadows =
        isDisabled ? null : (widget.shadow ?? custom?.shadow);

    late final Decoration innerDecoration;
    if (customDecoration != null) {
      if (customDecoration is BoxDecoration &&
          customDecoration.boxShadow != null &&
          customDecoration.boxShadow!.isNotEmpty) {
        effectiveShadows ??= customDecoration.boxShadow;
        innerDecoration = customDecoration.copyWith(boxShadow: const []);
      } else {
        innerDecoration = customDecoration;
      }
    } else if (configuredShape != null) {
      final ShapeBorder shapedWithBorder =
          configuredShape is OutlinedBorder
              ? configuredShape.copyWith(side: effectiveSide)
              : configuredShape;
      innerDecoration = ShapeDecoration(
        color: effectiveGradient == null ? effectiveBackgroundColor : null,
        gradient: effectiveGradient,
        shape: shapedWithBorder,
      );
    } else {
      innerDecoration = BoxDecoration(
        color: effectiveGradient == null ? effectiveBackgroundColor : null,
        gradient: effectiveGradient,
        borderRadius: BorderRadius.circular(effectiveRadius),
        border:
            effectiveSide.style == BorderStyle.none
                ? null
                : Border.fromBorderSide(effectiveSide),
      );
    }

    // 9. Build shared button content (preserves dimensions while loading).
    final Widget normalContent =
        widget.child ??
        Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.icon != null) widget.icon!,
            if (widget.icon != null &&
                (widget.text != null || widget.rightIcon != null))
              SizedBox(width: effectiveIconSpacing),
            if (widget.text != null)
              Flexible(
                child: Text(
                  widget.text!,
                  maxLines: effectiveMaxLines,
                  overflow: effectiveTextOverflow,
                  textAlign: effectiveTextAlign,
                  style: effectiveTextStyle,
                ),
              ),
            if (widget.rightIcon != null) ...[
              if (widget.text != null) SizedBox(width: effectiveIconSpacing),
              widget.rightIcon!,
            ],
          ],
        );

    final Widget loaderWidget =
        widget.loader ??
        SizedBox(
          key: const ValueKey('custom-button-loader'),
          width: effectiveLoaderSize,
          height: effectiveLoaderSize,
          child: CircularProgressIndicator(
            strokeWidth: effectiveLoaderStrokeWidth,
            valueColor: AlwaysStoppedAnimation<Color>(effectiveLoaderColor),
          ),
        );

    final Widget contentStack = DefaultTextStyle(
      style: effectiveTextStyle,
      child: IconTheme.merge(
        data: IconThemeData(
          color: effectiveForegroundColor,
          size: effectiveIconSize,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: widget.alignment,
              widthFactor:
                  (widget.expand || effectiveWidth != null) ? null : 1.0,
              heightFactor: 1.0,
              child: ExcludeSemantics(
                excluding: widget.isLoading,
                child: IgnorePointer(
                  ignoring: widget.isLoading,
                  child: AnimatedOpacity(
                    opacity: widget.isLoading ? 0.0 : 1.0,
                    duration: effectiveAnimationDuration,
                    child: normalContent,
                  ),
                ),
              ),
            ),
            AnimatedSwitcher(
              duration: effectiveAnimationDuration,
              child:
                  widget.isLoading
                      ? loaderWidget
                      : const SizedBox.shrink(
                        key: ValueKey('custom-button-idle'),
                      ),
            ),
          ],
        ),
      ),
    );

    final BoxConstraints effectiveConstraints = BoxConstraints(
      minWidth: effectiveWidth ?? effectiveMinWidth ?? 0.0,
      maxWidth: effectiveWidth ?? double.infinity,
      minHeight: effectiveHeight ?? minHeight ?? 0.0,
      maxHeight: effectiveHeight ?? double.infinity,
    );

    final Widget paddedContent = ConstrainedBox(
      constraints: effectiveConstraints,
      child: Padding(padding: effectivePadding, child: contentStack),
    );

    // 10. Wrap content with the selected interaction mechanism.
    Widget buttonSurface;
    if (interaction == CustomButtonInteraction.inkWell) {
      buttonSurface = Material(
        type:
            effectiveElevation > 0
                ? MaterialType.canvas
                : MaterialType.transparency,
        color: Colors.transparent,
        elevation: effectiveElevation,
        shape: clipAndMaterialShape,
        clipBehavior: effectiveClipBehavior,
        child: Ink(
          decoration: innerDecoration,
          child: InkWell(
            onTap: isInteractive ? widget.onTap : null,
            onTapDown: isInteractive ? widget.onTapDown : null,
            onTapUp: isInteractive ? widget.onTapUp : null,
            onTapCancel: isInteractive ? widget.onTapCancel : null,
            onLongPress: isInteractive ? widget.onLongPress : null,
            onDoubleTap: isInteractive ? widget.onDoubleTap : null,
            onSecondaryTap: isInteractive ? widget.onSecondaryTap : null,
            onHighlightChanged: isInteractive ? _handleHighlightChanged : null,
            onHover: isInteractive ? _handleHoverChanged : null,
            onFocusChange: _handleFocusChanged,
            focusNode: widget.focusNode,
            autofocus: widget.autofocus,
            mouseCursor: effectiveMouseCursor,
            splashColor: widget.splashColor ?? custom?.splashColor,
            highlightColor: widget.highlightColor ?? custom?.highlightColor,
            hoverColor: widget.hoverColor ?? custom?.hoverColor,
            focusColor: widget.focusColor ?? custom?.focusColor,
            overlayColor: effectiveOverlayColor,
            enableFeedback: effectiveEnableFeedback,
            customBorder: clipAndMaterialShape,
            excludeFromSemantics: true,
            child: paddedContent,
          ),
        ),
      );
    } else {
      final Color? stateOverlay =
          isInteractive
              ? _resolveGestureOverlayColor(
                states: states,
                highlightColor: widget.highlightColor ?? custom?.highlightColor,
                hoverColor: widget.hoverColor ?? custom?.hoverColor,
                focusColor: widget.focusColor ?? custom?.focusColor,
                overlayProperty: effectiveOverlayColor,
              )
              : null;

      Widget gestureInner = AnimatedContainer(
        duration: effectiveAnimationDuration,
        decoration: innerDecoration,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (stateOverlay != null)
              Positioned.fill(
                child: IgnorePointer(child: ColoredBox(color: stateOverlay)),
              ),
            paddedContent,
          ],
        ),
      );

      if (effectiveElevation > 0) {
        gestureInner = PhysicalShape(
          clipper: ShapeBorderClipper(shape: clipAndMaterialShape),
          clipBehavior: effectiveClipBehavior,
          elevation: effectiveElevation,
          color: Colors.transparent,
          child: gestureInner,
        );
      } else if (effectiveClipBehavior != Clip.none) {
        gestureInner = ClipPath(
          clipper: ShapeBorderClipper(shape: clipAndMaterialShape),
          clipBehavior: effectiveClipBehavior,
          child: gestureInner,
        );
      }

      buttonSurface = MouseRegion(
        cursor: effectiveMouseCursor,
        onEnter: isInteractive ? (_) => _handleHoverChanged(true) : null,
        onExit: isInteractive ? (_) => _handleHoverChanged(false) : null,
        child: FocusableActionDetector(
          enabled: isInteractive,
          focusNode: widget.focusNode,
          autofocus: widget.autofocus,
          onFocusChange: _handleFocusChanged,
          actions: <Type, Action<Intent>>{
            if (isInteractive && widget.onTap != null)
              ActivateIntent: CallbackAction<ActivateIntent>(
                onInvoke: (_) => widget.onTap?.call(),
              ),
          },
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            excludeFromSemantics: true,
            onTap: isInteractive ? widget.onTap : null,
            onTapDown:
                isInteractive && _hasPrimaryGesture
                    ? (details) {
                      _handleHighlightChanged(true);
                      widget.onTapDown?.call(details);
                    }
                    : null,
            onTapUp:
                isInteractive && _hasPrimaryGesture
                    ? (details) {
                      _handleHighlightChanged(false);
                      widget.onTapUp?.call(details);
                    }
                    : null,
            onTapCancel:
                isInteractive && _hasPrimaryGesture
                    ? () {
                      _handleHighlightChanged(false);
                      widget.onTapCancel?.call();
                    }
                    : null,
            onLongPress: isInteractive ? widget.onLongPress : null,
            onDoubleTap: isInteractive ? widget.onDoubleTap : null,
            onSecondaryTap: isInteractive ? widget.onSecondaryTap : null,
            child: gestureInner,
          ),
        ),
      );
    }

    // 11. Apply outer shadows without clipping them.
    if (effectiveShadows != null && effectiveShadows.isNotEmpty) {
      final Decoration shadowDecoration =
          configuredShape != null
              ? ShapeDecoration(
                shape: clipAndMaterialShape,
                shadows: effectiveShadows,
              )
              : BoxDecoration(
                borderRadius: BorderRadius.circular(effectiveRadius),
                boxShadow: effectiveShadows,
              );
      buttonSurface = DecoratedBox(
        decoration: shadowDecoration,
        child: buttonSurface,
      );
    }

    if (effectiveMargin != null) {
      buttonSurface = Padding(padding: effectiveMargin, child: buttonSurface);
    }

    if (widget.tooltip != null) {
      buttonSurface = Tooltip(
        message: widget.tooltip!,
        excludeFromSemantics: true,
        child: buttonSurface,
      );
    }

    final String? effectiveSemanticLabel =
        widget.semanticLabel ?? (widget.isLoading ? widget.text : null);

    return Semantics(
      container: true,
      button: true,
      enabled: isInteractive,
      label: effectiveSemanticLabel,
      tooltip: widget.tooltip,
      excludeSemantics:
          widget.excludeFromSemantics || widget.semanticLabel != null,
      onTap: isInteractive ? widget.onTap : null,
      onLongPress: isInteractive ? widget.onLongPress : null,
      child: buttonSurface,
    );
  }

  Color? _resolveGestureOverlayColor({
    required Set<WidgetState> states,
    Color? highlightColor,
    Color? hoverColor,
    Color? focusColor,
    WidgetStateProperty<Color?>? overlayProperty,
  }) {
    final resolvedFromProperty = overlayProperty?.resolve(states);
    if (resolvedFromProperty != null) {
      return resolvedFromProperty;
    }
    if (states.contains(WidgetState.pressed)) return highlightColor;
    if (states.contains(WidgetState.hovered)) return hoverColor;
    if (states.contains(WidgetState.focused)) return focusColor;
    return null;
  }
}
