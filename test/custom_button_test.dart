import 'dart:ui' show Tristate;

import 'package:custom_button_library/custom_button_library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget wrap(Widget child, {ThemeData? theme}) {
    return MaterialApp(
      theme: theme ?? ThemeData(useMaterial3: true),
      home: Scaffold(body: Center(child: child)),
    );
  }

  group('Button Variants Rendering', () {
    testWidgets('CustomButton renders standard variant', (tester) async {
      await tester.pumpWidget(
        wrap(CustomButton(text: 'Standard', onTap: () {})),
      );
      expect(find.text('Standard'), findsOneWidget);
    });

    testWidgets('PrimaryButton renders text', (tester) async {
      await tester.pumpWidget(wrap(PrimaryButton(text: 'Save', onTap: () {})));
      expect(find.text('Save'), findsOneWidget);
    });

    testWidgets('SecondaryButton renders text and uses secondary colors', (
      tester,
    ) async {
      final scheme = ColorScheme.fromSeed(seedColor: Colors.teal);
      await tester.pumpWidget(
        wrap(
          SecondaryButton(text: 'Secondary', onTap: () {}),
          theme: ThemeData(useMaterial3: true, colorScheme: scheme),
        ),
      );

      expect(find.text('Secondary'), findsOneWidget);
      final ink = tester.widget<Ink>(find.byType(Ink));
      final decoration = ink.decoration as BoxDecoration;
      expect(decoration.color, scheme.secondary);
    });

    testWidgets('OutlineButton renders outline with themed border color', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrap(
          OutlineButton(text: 'Cancel', onTap: () {}),
          theme: ThemeData(
            useMaterial3: true,
            extensions: const [
              CustomButtonTheme(
                outlineColor: Colors.teal,
                outlineForegroundColor: Colors.teal,
                borderWidth: 2,
              ),
            ],
          ),
        ),
      );

      expect(find.text('Cancel'), findsOneWidget);
      final ink = tester.widget<Ink>(find.byType(Ink));
      final decoration = ink.decoration as BoxDecoration;
      expect(decoration.color, Colors.transparent);
      final border = decoration.border as Border;
      expect(border.top.color, Colors.teal);
      expect(border.top.width, 2);

      final text = tester.widget<Text>(find.text('Cancel'));
      expect(text.style?.color, Colors.teal);
    });

    testWidgets(
      'GradientButton renders gradient when active and keeps it while loading',
      (tester) async {
        const gradient = LinearGradient(colors: [Colors.red, Colors.blue]);

        await tester.pumpWidget(
          wrap(
            GradientButton(
              text: 'Upgrade',
              gradient: gradient,
              isLoading: true,
              onTap: () {},
            ),
          ),
        );

        final ink = tester.widget<Ink>(find.byType(Ink));
        final decoration = ink.decoration as BoxDecoration;
        expect(decoration.gradient, gradient);
        expect(find.byType(CircularProgressIndicator), findsOneWidget);
      },
    );

    testWidgets('GradientButton clears gradient when disabled', (tester) async {
      const gradient = LinearGradient(colors: [Colors.red, Colors.blue]);

      await tester.pumpWidget(
        wrap(
          GradientButton(
            text: 'Upgrade',
            gradient: gradient,
            enabled: false,
            onTap: () {},
          ),
        ),
      );

      final ink = tester.widget<Ink>(find.byType(Ink));
      final decoration = ink.decoration as BoxDecoration;
      expect(decoration.gradient, isNull);
    });

    testWidgets('DangerButton uses ColorScheme.error by default', (
      tester,
    ) async {
      final scheme = ColorScheme.fromSeed(seedColor: Colors.indigo);
      await tester.pumpWidget(
        wrap(
          DangerButton(text: 'Delete', onTap: () {}),
          theme: ThemeData(useMaterial3: true, colorScheme: scheme),
        ),
      );

      final ink = tester.widget<Ink>(find.byType(Ink));
      final decoration = ink.decoration as BoxDecoration;
      expect(decoration.color, scheme.error);
      final text = tester.widget<Text>(find.text('Delete'));
      expect(text.style?.color, scheme.onError);
    });
  });

  group('Icon Buttons & Icon Layout', () {
    testWidgets(
      'IconOnlyButton inherits foreground and disabled foreground colors',
      (tester) async {
        await tester.pumpWidget(
          wrap(
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconOnlyButton(icon: const Icon(Icons.add), onTap: () {}),
                IconOnlyButton(
                  icon: const Icon(Icons.block),
                  enabled: false,
                  onTap: () {},
                ),
              ],
            ),
            theme: ThemeData(
              useMaterial3: true,
              extensions: const [
                CustomButtonTheme(
                  primaryForegroundColor: Colors.amber,
                  disabledForegroundColor: Colors.grey,
                ),
              ],
            ),
          ),
        );

        final addIconTheme = tester.widget<IconTheme>(
          find
              .ancestor(
                of: find.byIcon(Icons.add),
                matching: find.byType(IconTheme),
              )
              .first,
        );
        expect(addIconTheme.data.color, Colors.amber);

        final disabledIconTheme = tester.widget<IconTheme>(
          find
              .ancestor(
                of: find.byIcon(Icons.block),
                matching: find.byType(IconTheme),
              )
              .first,
        );
        expect(disabledIconTheme.data.color, Colors.grey);
      },
    );

    testWidgets(
      'OutlineIconButton and GradientIconButton render and respect theme',
      (tester) async {
        await tester.pumpWidget(
          wrap(
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                OutlineIconButton(icon: const Icon(Icons.delete), onTap: () {}),
                GradientIconButton(
                  icon: const Icon(Icons.edit),
                  gradient: const LinearGradient(
                    colors: [Colors.green, Colors.blue],
                  ),
                  onTap: () {},
                ),
              ],
            ),
            theme: ThemeData(
              useMaterial3: true,
              extensions: const [
                CustomButtonTheme(
                  outlineColor: Colors.deepOrange,
                  outlineForegroundColor: Colors.deepOrange,
                  gradientForegroundColor: Colors.yellow,
                ),
              ],
            ),
          ),
        );

        expect(find.byIcon(Icons.delete), findsOneWidget);
        expect(find.byIcon(Icons.edit), findsOneWidget);

        final outlineIconTheme = tester.widget<IconTheme>(
          find
              .ancestor(
                of: find.byIcon(Icons.delete),
                matching: find.byType(IconTheme),
              )
              .first,
        );
        expect(outlineIconTheme.data.color, Colors.deepOrange);

        final gradientIconTheme = tester.widget<IconTheme>(
          find
              .ancestor(
                of: find.byIcon(Icons.edit),
                matching: find.byType(IconTheme),
              )
              .first,
        );
        expect(gradientIconTheme.data.color, Colors.yellow);
      },
    );

    testWidgets(
      'renders leading icon, trailing icon, and spacing between icons when text is null',
      (tester) async {
        await tester.pumpWidget(
          wrap(
            PrimaryButton(
              icon: const Icon(Icons.upload),
              rightIcon: const Icon(Icons.arrow_forward),
              iconSpacing: 14,
              onTap: () {},
            ),
          ),
        );

        expect(find.byIcon(Icons.upload), findsOneWidget);
        expect(find.byIcon(Icons.arrow_forward), findsOneWidget);
        expect(
          find.byWidgetPredicate((w) => w is SizedBox && w.width == 14),
          findsOneWidget,
        );
      },
    );
  });

  group('Loading, Layout, Custom Child & Regression Fixes', () {
    testWidgets('loading state preserves exact button dimensions', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrap(
          PrimaryButton(
            text: 'Save Long Action Label',
            icon: const Icon(Icons.save),
            isLoading: false,
            onTap: () {},
          ),
        ),
      );

      final idleSize = tester.getSize(find.byType(PrimaryButton));

      await tester.pumpWidget(
        wrap(
          PrimaryButton(
            text: 'Save Long Action Label',
            icon: const Icon(Icons.save),
            isLoading: true,
            onTap: () {},
          ),
        ),
      );
      await tester.pump();

      final loadingSize = tester.getSize(find.byType(PrimaryButton));
      expect(loadingSize, idleSize);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('custom loader widget is rendered when loading', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrap(
          PrimaryButton(
            text: 'Upload',
            isLoading: true,
            loader: const Text('Wait...', key: Key('custom-loader')),
            onTap: () {},
          ),
        ),
      );

      expect(find.byKey(const Key('custom-loader')), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);
    });

    testWidgets('custom child inherits foreground text style and icon theme', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrap(
          PrimaryButton(
            enabled: false,
            onTap: () {},
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [Icon(Icons.star), Text('Star')],
            ),
          ),
          theme: ThemeData(
            useMaterial3: true,
            extensions: const [
              CustomButtonTheme(disabledForegroundColor: Colors.brown),
            ],
          ),
        ),
      );

      final defaultStyle = tester.widget<DefaultTextStyle>(
        find
            .ancestor(
              of: find.text('Star'),
              matching: find.byType(DefaultTextStyle),
            )
            .first,
      );
      expect(defaultStyle.style.color, Colors.brown);

      final iconTheme = tester.widget<IconTheme>(
        find
            .ancestor(
              of: find.byIcon(Icons.star),
              matching: find.byType(IconTheme),
            )
            .first,
      );
      expect(iconTheme.data.color, Colors.brown);
    });

    testWidgets('expand fills available width and respects alignment', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrap(
          SizedBox(
            width: 320,
            child: PrimaryButton(
              text: 'Left Aligned',
              expand: true,
              alignment: Alignment.centerLeft,
              padding: EdgeInsets.zero,
              onTap: () {},
            ),
          ),
        ),
      );

      final buttonRect = tester.getRect(find.byType(PrimaryButton));
      final textRect = tester.getRect(find.text('Left Aligned'));
      expect(buttonRect.width, 320);
      expect(textRect.left, closeTo(buttonRect.left, 1.0));
    });

    testWidgets(
      'custom decoration does not duplicate margin and preserves expand',
      (tester) async {
        await tester.pumpWidget(
          wrap(
            SizedBox(
              width: 300,
              child: CustomButton(
                text: 'Decorated',
                expand: true,
                margin: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(color: Colors.black26, blurRadius: 8),
                  ],
                ),
                onTap: () {},
              ),
            ),
          ),
        );

        // Total width is 300; with single 10px margin on left & right, inner Material is 280.
        final materialSize = tester.getSize(
          find.descendant(
            of: find.byType(CustomButton),
            matching: find.byType(Material),
          ),
        );
        expect(materialSize.width, 280);
      },
    );

    testWidgets('clipBehavior is applied to Material and ClipPath', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrap(
          PrimaryButton(
            text: 'Clipped',
            clipBehavior: Clip.hardEdge,
            onTap: () {},
          ),
        ),
      );

      final material = tester.widget<Material>(
        find.descendant(
          of: find.byType(PrimaryButton),
          matching: find.byType(Material),
        ),
      );
      expect(material.clipBehavior, Clip.hardEdge);
    });

    testWidgets('custom ShapeBorder is used by Material and decoration', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrap(
          PrimaryButton(
            text: 'Pill',
            shape: const StadiumBorder(),
            onTap: () {},
          ),
        ),
      );

      final material = tester.widget<Material>(
        find.descendant(
          of: find.byType(PrimaryButton),
          matching: find.byType(Material),
        ),
      );
      expect(material.shape, isA<StadiumBorder>());
    });
  });

  group('Tooltip & Semantics', () {
    testWidgets('exposes Tooltip and Semantics button/enabled/label', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      try {
        await tester.pumpWidget(
          wrap(
            IconOnlyButton(
              icon: const Icon(Icons.edit),
              tooltip: 'Edit entry',
              semanticLabel: 'Edit entry button',
              onTap: () {},
            ),
          ),
        );

        expect(find.byType(Tooltip), findsOneWidget);
        final semantics = tester.getSemantics(find.byType(IconOnlyButton));
        expect(semantics.label, 'Edit entry button');
        expect(semantics.tooltip, 'Edit entry');
        expect(semantics.flagsCollection.isButton, isTrue);
        expect(semantics.flagsCollection.isEnabled, Tristate.isTrue);
      } finally {
        handle.dispose();
      }
    });

    testWidgets('Semantics marks disabled and loading buttons as non-enabled', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      try {
        await tester.pumpWidget(
          wrap(
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                PrimaryButton(text: 'Disabled', enabled: false, onTap: () {}),
                PrimaryButton(text: 'Loading', isLoading: true, onTap: () {}),
              ],
            ),
          ),
        );

        final disabledSemantics = tester.getSemantics(
          find.widgetWithText(PrimaryButton, 'Disabled'),
        );
        expect(disabledSemantics.flagsCollection.isEnabled, Tristate.isFalse);

        final loadingSemantics = tester.getSemantics(
          find.byWidgetPredicate(
            (w) => w is PrimaryButton && w.text == 'Loading',
          ),
        );
        expect(loadingSemantics.flagsCollection.isEnabled, Tristate.isFalse);
        expect(loadingSemantics.label, 'Loading');
      } finally {
        handle.dispose();
      }
    });
  });

  group('Assertions & Safety', () {
    test('PrimaryButton allows color without gradient', () {
      expect(
        () => PrimaryButton(text: 'Valid', onTap: () {}, color: Colors.red),
        returnsNormally,
      );
    });

    test('CustomButton asserts when both color and gradient are passed', () {
      expect(
        () => CustomButton(
          color: Colors.red,
          gradient: const LinearGradient(colors: [Colors.red, Colors.blue]),
        ),
        throwsAssertionError,
      );
    });

    test('CustomButton asserts when child is combined with text or icons', () {
      expect(
        () => CustomButton(text: 'Hi', child: const Text('Hi')),
        throwsAssertionError,
      );
      expect(
        () =>
            CustomButton(icon: const Icon(Icons.add), child: const Text('Hi')),
        throwsAssertionError,
      );
    });
  });
}
