import 'package:custom_button_library/custom_button_library.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const ButtonShowcaseApp());
}

enum BrandPalette { indigo, teal, coral, slate }

class ButtonShowcaseApp extends StatefulWidget {
  const ButtonShowcaseApp({super.key});

  @override
  State<ButtonShowcaseApp> createState() => _ButtonShowcaseAppState();
}

class _ButtonShowcaseAppState extends State<ButtonShowcaseApp> {
  ThemeMode _themeMode = ThemeMode.system;
  CustomButtonInteraction _interaction = CustomButtonInteraction.inkWell;
  bool _useCustomButtonTheme = true;
  BrandPalette _palette = BrandPalette.indigo;

  Color get _seedColor => switch (_palette) {
    BrandPalette.indigo => const Color(0xFF3F51B5),
    BrandPalette.teal => const Color(0xFF00796B),
    BrandPalette.coral => const Color(0xFFD84315),
    BrandPalette.slate => const Color(0xFF455A64),
  };

  ThemeData _buildTheme(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: brightness,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      extensions: [
        if (_useCustomButtonTheme)
          CustomButtonTheme(
            interaction: _interaction,
            standardColor: scheme.surfaceContainerHighest,
            standardForegroundColor: scheme.onSurface,
            standardBorderColor: scheme.outlineVariant,
            primaryColor: scheme.primary,
            primaryForegroundColor: scheme.onPrimary,
            secondaryColor: scheme.secondaryContainer,
            secondaryForegroundColor: scheme.onSecondaryContainer,
            dangerColor: scheme.error,
            dangerForegroundColor: scheme.onError,
            outlineColor: scheme.primary,
            outlineForegroundColor: scheme.primary,
            gradient: LinearGradient(colors: [scheme.primary, scheme.tertiary]),
            gradientForegroundColor: scheme.onPrimary,
            disabledBackgroundColor: scheme.onSurface.withValues(alpha: 0.12),
            disabledForegroundColor: scheme.onSurface.withValues(alpha: 0.38),
            disabledBorderColor: scheme.onSurface.withValues(alpha: 0.16),
            borderColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.focused)) {
                return scheme.tertiary;
              }
              return null;
            }),
            hoverColor: scheme.onPrimary.withValues(alpha: 0.08),
            focusColor: scheme.onPrimary.withValues(alpha: 0.14),
            highlightColor: scheme.onPrimary.withValues(alpha: 0.18),
            textStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
            height: 48,
            borderRadius: 12,
            borderWidth: 1.5,
            loaderSize: 20,
            loaderStrokeWidth: 2.2,
            iconSize: 20,
            iconSpacing: 8,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            animationDuration: const Duration(milliseconds: 180),
          )
        else
          CustomButtonTheme(interaction: _interaction),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Custom Button Library Showcase',
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      themeMode: _themeMode,
      home: ButtonShowcasePage(
        themeMode: _themeMode,
        onThemeModeChanged: (mode) => setState(() => _themeMode = mode),
        interaction: _interaction,
        onInteractionChanged: (value) => setState(() => _interaction = value),
        useCustomButtonTheme: _useCustomButtonTheme,
        onUseCustomButtonThemeChanged:
            (value) => setState(() => _useCustomButtonTheme = value),
        palette: _palette,
        onPaletteChanged: (value) => setState(() => _palette = value),
      ),
    );
  }
}

class ButtonShowcasePage extends StatefulWidget {
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;
  final CustomButtonInteraction interaction;
  final ValueChanged<CustomButtonInteraction> onInteractionChanged;
  final bool useCustomButtonTheme;
  final ValueChanged<bool> onUseCustomButtonThemeChanged;
  final BrandPalette palette;
  final ValueChanged<BrandPalette> onPaletteChanged;

  const ButtonShowcasePage({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
    required this.interaction,
    required this.onInteractionChanged,
    required this.useCustomButtonTheme,
    required this.onUseCustomButtonThemeChanged,
    required this.palette,
    required this.onPaletteChanged,
  });

  @override
  State<ButtonShowcasePage> createState() => _ButtonShowcasePageState();
}

class _ButtonShowcasePageState extends State<ButtonShowcasePage> {
  bool _interactiveLoading = false;
  bool _interactiveEnabled = true;
  final FocusNode _focusDemoNode = FocusNode();

  final Map<String, int> _eventCounts = {
    'tap': 0,
    'tapDown': 0,
    'tapUp': 0,
    'tapCancel': 0,
    'longPress': 0,
    'doubleTap': 0,
    'secondaryTap': 0,
  };
  final List<String> _eventLog = [];

  @override
  void dispose() {
    _focusDemoNode.dispose();
    super.dispose();
  }

  void _recordEvent(String name, [String detail = '']) {
    setState(() {
      _eventCounts[name] = (_eventCounts[name] ?? 0) + 1;
      final suffix = detail.isEmpty ? '' : ' ($detail)';
      _eventLog.insert(0, '$name #${_eventCounts[name]}$suffix');
      if (_eventLog.length > 12) {
        _eventLog.removeLast();
      }
    });
  }

  void _clearEvents() {
    setState(() {
      for (final key in _eventCounts.keys) {
        _eventCounts[key] = 0;
      }
      _eventLog.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: scheme.surface,
      appBar: AppBar(
        title: const Text('Custom Button Library Showcase'),
        centerTitle: false,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 900;
          final horizontalPadding = isWide ? 32.0 : 16.0;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1120),
              child: ListView(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: 20,
                ),
                children: [
                  _buildControlsCard(textTheme),
                  _buildCallbackPlaygroundCard(scheme, textTheme),
                  _buildVariantsCard(),
                  _buildStatesCard(),
                  _buildIconButtonsCard(scheme),
                  _buildCustomizationCard(scheme),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildControlsCard(TextTheme textTheme) {
    return _SectionCard(
      title: 'Runtime Theme & Interaction Controls',
      subtitle:
          'Switch interaction engine, brightness mode, seed palette, and CustomButtonTheme live.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 16,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Interaction Mode', style: textTheme.labelLarge),
                  const SizedBox(height: 6),
                  SegmentedButton<CustomButtonInteraction>(
                    segments: const [
                      ButtonSegment(
                        value: CustomButtonInteraction.inkWell,
                        label: Text('InkWell'),
                        icon: Icon(Icons.water_drop_outlined),
                      ),
                      ButtonSegment(
                        value: CustomButtonInteraction.gestureDetector,
                        label: Text('GestureDetector'),
                        icon: Icon(Icons.touch_app_outlined),
                      ),
                    ],
                    selected: {widget.interaction},
                    onSelectionChanged:
                        (set) => widget.onInteractionChanged(set.first),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Theme Mode', style: textTheme.labelLarge),
                  const SizedBox(height: 6),
                  SegmentedButton<ThemeMode>(
                    segments: const [
                      ButtonSegment(
                        value: ThemeMode.system,
                        label: Text('System'),
                      ),
                      ButtonSegment(
                        value: ThemeMode.light,
                        label: Text('Light'),
                      ),
                      ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
                    ],
                    selected: {widget.themeMode},
                    onSelectionChanged:
                        (set) => widget.onThemeModeChanged(set.first),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              FilterChip(
                label: const Text('Use CustomButtonTheme'),
                selected: widget.useCustomButtonTheme,
                onSelected: widget.onUseCustomButtonThemeChanged,
              ),
              ...BrandPalette.values.map((palette) {
                final label = switch (palette) {
                  BrandPalette.indigo => 'Indigo',
                  BrandPalette.teal => 'Teal',
                  BrandPalette.coral => 'Coral',
                  BrandPalette.slate => 'Slate',
                };
                return ChoiceChip(
                  label: Text(label),
                  selected: widget.palette == palette,
                  onSelected: (_) => widget.onPaletteChanged(palette),
                );
              }),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCallbackPlaygroundCard(ColorScheme scheme, TextTheme textTheme) {
    return _SectionCard(
      title: 'Interactive Callback Playground',
      subtitle:
          'Test tap, tap down/up/cancel, long press, double tap, and secondary tap (right-click on desktop/web).',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              PrimaryButton(
                text: 'Interact With Me',
                icon: const Icon(Icons.ads_click),
                tooltip: 'Supports tap, long press, double tap & right-click',
                isLoading: _interactiveLoading,
                enabled: _interactiveEnabled,
                onTap: () => _recordEvent('tap'),
                onTapDown:
                    (d) => _recordEvent(
                      'tapDown',
                      '${d.localPosition.dx.toStringAsFixed(0)},${d.localPosition.dy.toStringAsFixed(0)}',
                    ),
                onTapUp:
                    (d) => _recordEvent(
                      'tapUp',
                      '${d.localPosition.dx.toStringAsFixed(0)},${d.localPosition.dy.toStringAsFixed(0)}',
                    ),
                onTapCancel: () => _recordEvent('tapCancel'),
                onLongPress: () => _recordEvent('longPress'),
                onDoubleTap: () => _recordEvent('doubleTap'),
                onSecondaryTap: () => _recordEvent('secondaryTap'),
              ),
              FilterChip(
                label: const Text('Loading'),
                selected: _interactiveLoading,
                onSelected: (v) => setState(() => _interactiveLoading = v),
              ),
              FilterChip(
                label: const Text('Enabled'),
                selected: _interactiveEnabled,
                onSelected: (v) => setState(() => _interactiveEnabled = v),
              ),
              OutlineButton(
                text: 'Clear Log',
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                onTap: _clearEvents,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children:
                _eventCounts.entries
                    .map(
                      (entry) => Chip(
                        label: Text('${entry.key}: ${entry.value}'),
                        visualDensity: VisualDensity.compact,
                      ),
                    )
                    .toList(),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child:
                _eventLog.isEmpty
                    ? Text(
                      'No events recorded yet. Tap, double-tap, long-press, drag off to cancel, or right-click the button above.',
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    )
                    : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:
                          _eventLog
                              .map(
                                (item) => Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 2,
                                  ),
                                  child: Text(item, style: textTheme.bodySmall),
                                ),
                              )
                              .toList(),
                    ),
          ),
        ],
      ),
    );
  }

  Widget _buildVariantsCard() {
    return _SectionCard(
      title: 'Button Variants',
      subtitle:
          'All built-in variants share the same rendering and theme engine.',
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          CustomButton(
            text: 'Standard',
            onTap: () => _recordEvent('tap', 'Standard'),
          ),
          PrimaryButton(
            text: 'Primary',
            onTap: () => _recordEvent('tap', 'Primary'),
          ),
          SecondaryButton(
            text: 'Secondary',
            onTap: () => _recordEvent('tap', 'Secondary'),
          ),
          OutlineButton(
            text: 'Outline',
            onTap: () => _recordEvent('tap', 'Outline'),
          ),
          GradientButton(
            text: 'Gradient',
            gradient: const LinearGradient(
              colors: [Color(0xFF7B1FA2), Color(0xFF1976D2)],
            ),
            onTap: () => _recordEvent('tap', 'Gradient'),
          ),
          DangerButton(
            text: 'Danger',
            icon: const Icon(Icons.delete_outline),
            onTap: () => _recordEvent('tap', 'Danger'),
          ),
        ],
      ),
    );
  }

  Widget _buildStatesCard() {
    return _SectionCard(
      title: 'Button States',
      subtitle:
          'Normal, disabled, loading (dimension-preserving), hover, press, and keyboard focus.',
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          PrimaryButton(
            text: 'Normal',
            onTap: () => _recordEvent('tap', 'Normal'),
          ),
          PrimaryButton(
            text: 'Disabled',
            enabled: false,
            onTap: () => _recordEvent('tap', 'Should not fire'),
          ),
          OutlineButton(text: 'Outline Disabled', enabled: false, onTap: () {}),
          PrimaryButton(
            text: 'Save Changes',
            isLoading: true,
            onTap: () => _recordEvent('tap', 'Should not fire'),
          ),
          OutlineButton(
            text: 'Focused Demo',
            focusNode: _focusDemoNode,
            onTap: () => _recordEvent('tap', 'Focused Demo'),
          ),
          SecondaryButton(
            text: 'Focus Button',
            onTap: () => _focusDemoNode.requestFocus(),
          ),
        ],
      ),
    );
  }

  Widget _buildIconButtonsCard(ColorScheme scheme) {
    return _SectionCard(
      title: 'Icon-Only Buttons',
      subtitle:
          'Filled, outline, gradient, sized, loading, and disabled icon buttons.',
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          IconOnlyButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Edit',
            semanticLabel: 'Edit item',
            onTap: () => _recordEvent('tap', 'IconOnlyButton'),
          ),
          OutlineIconButton(
            icon: const Icon(Icons.delete_outline),
            borderColor: scheme.error,
            iconColor: scheme.error,
            tooltip: 'Delete',
            onTap: () => _recordEvent('tap', 'OutlineIconButton'),
          ),
          GradientIconButton(
            icon: const Icon(Icons.auto_awesome),
            gradient: const LinearGradient(
              colors: [Color(0xFF00897B), Color(0xFF26A69A)],
            ),
            tooltip: 'Sparkle',
            onTap: () => _recordEvent('tap', 'GradientIconButton'),
          ),
          IconOnlyButton(
            icon: const Icon(Icons.play_arrow),
            size: 56,
            borderRadius: 28,
            elevation: 4,
            tooltip: 'Play',
            onTap: () => _recordEvent('tap', 'Large Icon'),
          ),
          IconOnlyButton(
            icon: const Icon(Icons.refresh),
            isLoading: true,
            tooltip: 'Refreshing',
            onTap: () {},
          ),
          IconOnlyButton(
            icon: const Icon(Icons.download),
            enabled: false,
            tooltip: 'Unavailable',
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildCustomizationCard(ColorScheme scheme) {
    return _SectionCard(
      title: 'Customization & Layout',
      subtitle:
          'Sizes, radii, borders, shadows, icons, custom child, custom loader, tooltips, and full width.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              PrimaryButton(
                text: 'Compact',
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
                onTap: () {},
              ),
              PrimaryButton(
                text: 'Pill Shape',
                shape: const StadiumBorder(),
                onTap: () {},
              ),
              OutlineButton(
                text: 'Thick Border',
                borderWidth: 2.5,
                borderColor: scheme.tertiary,
                textColor: scheme.tertiary,
                borderRadius: 16,
                onTap: () {},
              ),
              GradientButton(
                text: 'Shadowed',
                gradient: const LinearGradient(
                  colors: [Color(0xFFEC407A), Color(0xFFFF7043)],
                ),
                shadow: [
                  BoxShadow(
                    color: const Color(0xFFEC407A).withValues(alpha: 0.35),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
                onTap: () {},
              ),
              PrimaryButton(
                text: 'Leading & Trailing',
                icon: const Icon(Icons.cloud_upload_outlined),
                rightIcon: const Icon(Icons.arrow_forward),
                onTap: () {},
              ),
              PrimaryButton(
                text: 'Custom Loader',
                isLoading: true,
                loader: const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    color: Colors.amberAccent,
                  ),
                ),
                onTap: () {},
              ),
              PrimaryButton(
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.verified_outlined, size: 18),
                    SizedBox(width: 8),
                    Text('Custom Child'),
                  ],
                ),
                onTap: () {},
              ),
              CustomButton(
                text: 'Custom Decoration',
                decoration: BoxDecoration(
                  color: scheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: scheme.secondary, width: 1.5),
                ),
                textColor: scheme.onSecondaryContainer,
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 14),
          PrimaryButton(
            text: 'Full Width Button (with Tooltip)',
            icon: const Icon(Icons.check_circle_outline),
            expand: true,
            tooltip: 'Full width action',
            onTap: () => _recordEvent('tap', 'Full Width'),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;

  const _SectionCard({required this.title, this.subtitle, required this.child});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 0.5,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 4),
              Text(
                subtitle!,
                style: textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: 14),
            child,
          ],
        ),
      ),
    );
  }
}
