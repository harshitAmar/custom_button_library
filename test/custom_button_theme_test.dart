import 'package:custom_button_library/custom_button_library.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CustomButtonTheme Unit Tests', () {
    test('copyWith updates all fields and preserves unspecified ones', () {
      const base = CustomButtonTheme(
        interaction: CustomButtonInteraction.inkWell,
        enableFeedback: true,
        standardColor: Colors.grey,
        standardForegroundColor: Colors.black,
        standardBorderColor: Colors.black26,
        primaryColor: Colors.blue,
        primaryForegroundColor: Colors.white,
        secondaryColor: Colors.teal,
        secondaryForegroundColor: Colors.white,
        dangerColor: Colors.red,
        dangerForegroundColor: Colors.white,
        outlineColor: Colors.blue,
        outlineBackgroundColor: Colors.transparent,
        outlineForegroundColor: Colors.blue,
        gradient: LinearGradient(colors: [Colors.blue, Colors.purple]),
        gradientForegroundColor: Colors.white,
        disabledBackgroundColor: Colors.black12,
        disabledForegroundColor: Colors.black38,
        disabledBorderColor: Colors.black26,
        loadingBackgroundColor: Colors.blueGrey,
        loadingForegroundColor: Colors.white70,
        loadingBorderColor: Colors.grey,
        splashColor: Colors.white24,
        highlightColor: Colors.white12,
        hoverColor: Colors.white10,
        focusColor: Colors.white30,
        overlayColor: Colors.white12,
        textStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        textOverflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        maxLines: 1,
        height: 48,
        minHeight: 40,
        minWidth: 80,
        width: 200,
        borderRadius: 10,
        borderWidth: 1.5,
        padding: EdgeInsets.all(12),
        margin: EdgeInsets.all(4),
        iconSize: 20,
        iconSpacing: 8,
        loaderSize: 20,
        loaderStrokeWidth: 2,
        loaderColor: Colors.white,
        borderSide: BorderSide(color: Colors.blue, width: 1),
        shape: StadiumBorder(),
        shadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
        elevation: 2,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(color: Colors.amber),
        animationDuration: Duration(milliseconds: 150),
      );

      final updated = base.copyWith(
        interaction: CustomButtonInteraction.gestureDetector,
        enableFeedback: false,
        standardColor: Colors.brown,
        standardForegroundColor: Colors.amber,
        standardBorderColor: Colors.brown,
        primaryColor: Colors.indigo,
        primaryForegroundColor: Colors.yellow,
        secondaryColor: Colors.cyan,
        secondaryForegroundColor: Colors.black,
        dangerColor: Colors.deepOrange,
        dangerForegroundColor: Colors.black,
        outlineColor: Colors.green,
        outlineBackgroundColor: Colors.greenAccent,
        outlineForegroundColor: Colors.green,
        gradient: const LinearGradient(colors: [Colors.pink, Colors.orange]),
        gradientForegroundColor: Colors.black,
        backgroundColor: const WidgetStatePropertyAll(Colors.lime),
        foregroundColor: const WidgetStatePropertyAll(Colors.black),
        borderColor: const WidgetStatePropertyAll(Colors.purple),
        stateOverlayColor: const WidgetStatePropertyAll(Colors.black12),
        mouseCursor: const WidgetStatePropertyAll(SystemMouseCursors.grab),
        disabledBackgroundColor: Colors.grey,
        disabledForegroundColor: Colors.white54,
        disabledBorderColor: Colors.grey,
        loadingBackgroundColor: Colors.indigoAccent,
        loadingForegroundColor: Colors.white,
        loadingBorderColor: Colors.indigo,
        splashColor: Colors.amber,
        highlightColor: Colors.cyan,
        hoverColor: Colors.lime,
        focusColor: Colors.pink,
        overlayColor: Colors.teal,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        textOverflow: TextOverflow.fade,
        textAlign: TextAlign.left,
        maxLines: 2,
        height: 56,
        minHeight: 44,
        minWidth: 100,
        width: 240,
        borderRadius: 20,
        borderWidth: 2.5,
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.all(8),
        iconSize: 24,
        iconSpacing: 12,
        loaderSize: 26,
        loaderStrokeWidth: 3,
        loaderColor: Colors.amber,
        borderSide: const BorderSide(color: Colors.red, width: 2),
        shape: const RoundedRectangleBorder(),
        shadow: const [BoxShadow(color: Colors.black38, blurRadius: 8)],
        elevation: 6,
        clipBehavior: Clip.hardEdge,
        decoration: const BoxDecoration(color: Colors.teal),
        animationDuration: const Duration(milliseconds: 300),
      );

      expect(updated.interaction, CustomButtonInteraction.gestureDetector);
      expect(updated.enableFeedback, isFalse);
      expect(updated.standardColor, Colors.brown);
      expect(updated.primaryColor, Colors.indigo);
      expect(updated.secondaryColor, Colors.cyan);
      expect(updated.dangerColor, Colors.deepOrange);
      expect(updated.outlineColor, Colors.green);
      expect(updated.outlineBackgroundColor, Colors.greenAccent);
      expect(updated.gradientForegroundColor, Colors.black);
      expect(updated.backgroundColor?.resolve({}), Colors.lime);
      expect(updated.foregroundColor?.resolve({}), Colors.black);
      expect(updated.borderColor?.resolve({}), Colors.purple);
      expect(updated.stateOverlayColor?.resolve({}), Colors.black12);
      expect(updated.mouseCursor?.resolve({}), SystemMouseCursors.grab);
      expect(updated.disabledBorderColor, Colors.grey);
      expect(updated.loadingBackgroundColor, Colors.indigoAccent);
      expect(updated.loadingForegroundColor, Colors.white);
      expect(updated.loadingBorderColor, Colors.indigo);
      expect(updated.splashColor, Colors.amber);
      expect(updated.highlightColor, Colors.cyan);
      expect(updated.hoverColor, Colors.lime);
      expect(updated.focusColor, Colors.pink);
      expect(updated.overlayColor, Colors.teal);
      expect(updated.textStyle?.fontSize, 16);
      expect(updated.textOverflow, TextOverflow.fade);
      expect(updated.textAlign, TextAlign.left);
      expect(updated.maxLines, 2);
      expect(updated.height, 56);
      expect(updated.minHeight, 44);
      expect(updated.minWidth, 100);
      expect(updated.width, 240);
      expect(updated.borderRadius, 20);
      expect(updated.borderWidth, 2.5);
      expect(updated.padding, const EdgeInsets.all(16));
      expect(updated.margin, const EdgeInsets.all(8));
      expect(updated.iconSize, 24);
      expect(updated.iconSpacing, 12);
      expect(updated.loaderSize, 26);
      expect(updated.loaderStrokeWidth, 3);
      expect(updated.loaderColor, Colors.amber);
      expect(updated.borderSide, const BorderSide(color: Colors.red, width: 2));
      expect(updated.shape, const RoundedRectangleBorder());
      expect(updated.shadow?.first.blurRadius, 8);
      expect(updated.elevation, 6);
      expect(updated.clipBehavior, Clip.hardEdge);
      expect(updated.decoration, const BoxDecoration(color: Colors.teal));
      expect(updated.animationDuration, const Duration(milliseconds: 300));

      // Equality check on unchanged copyWith
      expect(base.copyWith(), base);
    });

    test('lerp interpolates colors, doubles, padding, shadows, and states', () {
      const a = CustomButtonTheme(
        interaction: CustomButtonInteraction.inkWell,
        primaryColor: Color(0xFF000000),
        primaryForegroundColor: Color(0xFFFFFFFF),
        height: 40,
        borderRadius: 4,
        borderWidth: 1,
        loaderSize: 16,
        loaderStrokeWidth: 2,
        iconSize: 16,
        iconSpacing: 4,
        elevation: 0,
        padding: EdgeInsets.symmetric(horizontal: 10),
        margin: EdgeInsets.all(0),
        shadow: [BoxShadow(color: Color(0x00000000), blurRadius: 0)],
        backgroundColor: WidgetStatePropertyAll(Color(0xFF000000)),
        animationDuration: Duration(milliseconds: 100),
      );

      const b = CustomButtonTheme(
        interaction: CustomButtonInteraction.gestureDetector,
        primaryColor: Color(0xFFFFFFFF),
        primaryForegroundColor: Color(0xFF000000),
        height: 60,
        borderRadius: 24,
        borderWidth: 3,
        loaderSize: 24,
        loaderStrokeWidth: 4,
        iconSize: 24,
        iconSpacing: 12,
        elevation: 8,
        padding: EdgeInsets.symmetric(horizontal: 30),
        margin: EdgeInsets.all(16),
        shadow: [BoxShadow(color: Color(0xFF000000), blurRadius: 10)],
        backgroundColor: WidgetStatePropertyAll(Color(0xFFFFFFFF)),
        animationDuration: Duration(milliseconds: 300),
      );

      final mid = a.lerp(b, 0.5);
      expect(mid.height, 50);
      expect(mid.borderRadius, 14);
      expect(mid.borderWidth, 2);
      expect(mid.loaderSize, 20);
      expect(mid.loaderStrokeWidth, 3);
      expect(mid.iconSize, 20);
      expect(mid.iconSpacing, 8);
      expect(mid.elevation, 4);
      expect(mid.padding, const EdgeInsets.symmetric(horizontal: 20));
      expect(mid.margin, const EdgeInsets.all(8));
      expect(mid.shadow?.first.blurRadius, 5);
      expect(mid.primaryColor, Color.lerp(a.primaryColor, b.primaryColor, 0.5));
      expect(
        mid.backgroundColor?.resolve({}),
        Color.lerp(const Color(0xFF000000), const Color(0xFFFFFFFF), 0.5),
      );
      expect(mid.animationDuration, const Duration(milliseconds: 200));
      expect(mid.interaction, CustomButtonInteraction.gestureDetector);
      expect(a.lerp(null, 0.5), a);
    });
  });

  group('Theme Resolution in Light, Dark, and Animated Themes', () {
    testWidgets('falls back to ColorScheme in light and dark themes', (
      tester,
    ) async {
      final lightScheme = ColorScheme.fromSeed(
        seedColor: Colors.teal,
        brightness: Brightness.light,
      );
      final darkScheme = ColorScheme.fromSeed(
        seedColor: Colors.teal,
        brightness: Brightness.dark,
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(useMaterial3: true, colorScheme: lightScheme),
          darkTheme: ThemeData(useMaterial3: true, colorScheme: darkScheme),
          themeMode: ThemeMode.light,
          home: Scaffold(body: PrimaryButton(text: 'Theme', onTap: () {})),
        ),
      );

      var ink = tester.widget<Ink>(find.byType(Ink));
      expect((ink.decoration as BoxDecoration).color, lightScheme.primary);

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(useMaterial3: true, colorScheme: lightScheme),
          darkTheme: ThemeData(useMaterial3: true, colorScheme: darkScheme),
          themeMode: ThemeMode.dark,
          home: Scaffold(body: PrimaryButton(text: 'Theme', onTap: () {})),
        ),
      );
      await tester.pumpAndSettle();

      ink = tester.widget<Ink>(find.byType(Ink));
      expect((ink.decoration as BoxDecoration).color, darkScheme.primary);
    });

    testWidgets('applies WidgetStateProperty colors on hover and disabled', (
      tester,
    ) async {
      final buttonTheme = CustomButtonTheme(
        interaction: CustomButtonInteraction.gestureDetector,
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) return Colors.grey;
          if (states.contains(WidgetState.hovered)) return Colors.orange;
          return Colors.indigo;
        }),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) return Colors.black38;
          if (states.contains(WidgetState.hovered)) return Colors.black;
          return Colors.white;
        }),
        borderColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.hovered)) return Colors.yellow;
          return Colors.transparent;
        }),
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(useMaterial3: true, extensions: [buttonTheme]),
          home: Scaffold(
            body: Center(child: PrimaryButton(text: 'Stateful', onTap: () {})),
          ),
        ),
      );

      AnimatedContainer container = tester.widget<AnimatedContainer>(
        find.byType(AnimatedContainer),
      );
      expect((container.decoration as BoxDecoration).color, Colors.indigo);

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(gesture.removePointer);
      await gesture.addPointer(location: Offset.zero);
      await tester.pump();
      await gesture.moveTo(tester.getCenter(find.text('Stateful')));
      await tester.pumpAndSettle();

      container = tester.widget<AnimatedContainer>(
        find.byType(AnimatedContainer),
      );
      final hoveredDecoration = container.decoration as BoxDecoration;
      expect(hoveredDecoration.color, Colors.orange);
      expect((hoveredDecoration.border as Border).top.color, Colors.yellow);
      expect(
        tester.widget<Text>(find.text('Stateful')).style?.color,
        Colors.black,
      );
    });

    testWidgets(
      'applies typography, dimensions, and loader styling from theme',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData(
              useMaterial3: true,
              extensions: const [
                CustomButtonTheme(
                  minWidth: 160,
                  minHeight: 58,
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  iconSize: 18,
                  loaderColor: Colors.amber,
                  loaderSize: 28,
                  loaderStrokeWidth: 3.5,
                  textStyle: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    decoration: TextDecoration.underline,
                  ),
                  textAlign: TextAlign.left,
                  textOverflow: TextOverflow.clip,
                ),
              ],
            ),
            home: Scaffold(
              body: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  PrimaryButton(
                    text: 'Styled',
                    icon: const Icon(Icons.bolt),
                    onTap: () {},
                  ),
                  PrimaryButton(text: 'Loading', isLoading: true, onTap: () {}),
                ],
              ),
            ),
          ),
        );

        final styledSize = tester.getSize(
          find.widgetWithText(PrimaryButton, 'Styled'),
        );
        expect(styledSize.width, greaterThanOrEqualTo(160));
        expect(styledSize.height, greaterThanOrEqualTo(58));

        final textWidget = tester.widget<Text>(find.text('Styled'));
        expect(textWidget.style?.fontSize, 17);
        expect(textWidget.style?.fontWeight, FontWeight.w700);
        expect(textWidget.style?.letterSpacing, 1.2);
        expect(textWidget.style?.decoration, TextDecoration.underline);
        expect(textWidget.textAlign, TextAlign.left);
        expect(textWidget.overflow, TextOverflow.clip);

        final iconTheme = tester.widget<IconTheme>(
          find
              .ancestor(
                of: find.byIcon(Icons.bolt),
                matching: find.byType(IconTheme),
              )
              .first,
        );
        expect(iconTheme.data.size, 18);

        final loaderBox = tester.widget<SizedBox>(
          find.byKey(const ValueKey('custom-button-loader')),
        );
        expect(loaderBox.width, 28);
        expect(loaderBox.height, 28);

        final indicator = tester.widget<CircularProgressIndicator>(
          find.byType(CircularProgressIndicator),
        );
        expect(indicator.strokeWidth, 3.5);
        expect(
          (indicator.valueColor as AlwaysStoppedAnimation<Color>).value,
          Colors.amber,
        );
      },
    );

    testWidgets(
      'interpolates CustomButtonTheme smoothly during AnimatedTheme switch',
      (tester) async {
        Widget buildApp(CustomButtonTheme buttonTheme) {
          return MaterialApp(
            theme: ThemeData(useMaterial3: true, extensions: [buttonTheme]),
            home: Scaffold(body: PrimaryButton(text: 'Animated', onTap: () {})),
          );
        }

        await tester.pumpWidget(
          buildApp(
            const CustomButtonTheme(
              primaryColor: Color(0xFF000000),
              height: 40,
            ),
          ),
        );

        await tester.pumpWidget(
          buildApp(
            const CustomButtonTheme(
              primaryColor: Color(0xFFFFFFFF),
              height: 60,
            ),
          ),
        );

        // Default MaterialApp theme animation duration is 200ms; pump halfway.
        await tester.pump(const Duration(milliseconds: 100));
        final size = tester.getSize(find.byType(PrimaryButton));
        expect(size.height, greaterThan(40));
        expect(size.height, lessThan(60));

        await tester.pumpAndSettle();
        expect(tester.getSize(find.byType(PrimaryButton)).height, 60);
      },
    );

    testWidgets('applies standard variant and disabled/loading border colors', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            useMaterial3: true,
            extensions: const [
              CustomButtonTheme(
                standardColor: Colors.lime,
                standardForegroundColor: Colors.black,
                standardBorderColor: Colors.green,
                disabledBorderColor: Colors.grey,
                loadingBackgroundColor: Colors.purple,
                loadingForegroundColor: Colors.yellow,
                loadingBorderColor: Colors.pink,
              ),
            ],
          ),
          home: Scaffold(
            body: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomButton(text: 'Standard', onTap: () {}),
                OutlineButton(
                  text: 'DisabledOutline',
                  enabled: false,
                  onTap: () {},
                ),
                OutlineButton(
                  text: 'LoadingOutline',
                  isLoading: true,
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      );

      final standardInk = tester.widget<Ink>(
        find.descendant(
          of: find.widgetWithText(CustomButton, 'Standard'),
          matching: find.byType(Ink),
        ),
      );
      final standardDec = standardInk.decoration as BoxDecoration;
      expect(standardDec.color, Colors.lime);
      expect((standardDec.border as Border).top.color, Colors.green);

      final disabledInk = tester.widget<Ink>(
        find.descendant(
          of: find.widgetWithText(OutlineButton, 'DisabledOutline'),
          matching: find.byType(Ink),
        ),
      );
      final disabledDec = disabledInk.decoration as BoxDecoration;
      expect(disabledDec.color, Colors.transparent);
      expect((disabledDec.border as Border).top.color, Colors.grey);

      final loadingInk = tester.widget<Ink>(
        find.descendant(
          of: find.byWidgetPredicate(
            (w) => w is OutlineButton && w.text == 'LoadingOutline',
          ),
          matching: find.byType(Ink),
        ),
      );
      final loadingDec = loadingInk.decoration as BoxDecoration;
      expect(loadingDec.color, Colors.purple);
      expect((loadingDec.border as Border).top.color, Colors.pink);
    });
  });
}
