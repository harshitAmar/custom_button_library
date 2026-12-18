import 'package:custom_button_library/custom_button_library.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget wrap(Widget child, {CustomButtonTheme? buttonTheme}) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        extensions: [if (buttonTheme != null) buttonTheme],
      ),
      home: Scaffold(body: Center(child: child)),
    );
  }

  for (final mode in CustomButtonInteraction.values) {
    group('Interaction mode: ${mode.name}', () {
      testWidgets('uses expected underlying interaction widget', (
        tester,
      ) async {
        await tester.pumpWidget(
          wrap(
            PrimaryButton(text: 'Mode Check', interaction: mode, onTap: () {}),
          ),
        );

        if (mode == CustomButtonInteraction.inkWell) {
          expect(
            find.descendant(
              of: find.byType(PrimaryButton),
              matching: find.byType(InkWell),
            ),
            findsOneWidget,
          );
        } else {
          expect(
            find.descendant(
              of: find.byType(PrimaryButton),
              matching: find.byType(InkWell),
            ),
            findsNothing,
          );
          expect(
            find.descendant(
              of: find.byType(PrimaryButton),
              matching: find.byType(GestureDetector),
            ),
            findsOneWidget,
          );
        }
      });

      testWidgets('fires onTap, onTapDown, and onTapUp', (tester) async {
        int tapCount = 0;
        TapDownDetails? downDetails;
        TapUpDetails? upDetails;

        await tester.pumpWidget(
          wrap(
            PrimaryButton(
              text: 'Tap Me',
              interaction: mode,
              onTap: () => tapCount++,
              onTapDown: (d) => downDetails = d,
              onTapUp: (d) => upDetails = d,
            ),
          ),
        );

        await tester.tap(find.text('Tap Me'));
        await tester.pump(kDoubleTapTimeout);

        expect(tapCount, 1);
        expect(downDetails, isNotNull);
        expect(upDetails, isNotNull);
      });

      testWidgets('fires onTapCancel when pointer drags away', (tester) async {
        int tapCount = 0;
        int downCount = 0;
        int cancelCount = 0;

        await tester.pumpWidget(
          wrap(
            PrimaryButton(
              text: 'Cancel Me',
              interaction: mode,
              onTap: () => tapCount++,
              onTapDown: (_) => downCount++,
              onTapCancel: () => cancelCount++,
            ),
          ),
        );

        final center = tester.getCenter(find.text('Cancel Me'));
        final gesture = await tester.startGesture(center);
        await tester.pump();
        await gesture.moveBy(const Offset(0, 200));
        await tester.pump();
        await gesture.up();
        await tester.pump();

        expect(downCount, 1);
        expect(cancelCount, 1);
        expect(tapCount, 0);
      });

      testWidgets('fires onLongPress', (tester) async {
        int longPressCount = 0;

        await tester.pumpWidget(
          wrap(
            PrimaryButton(
              text: 'Hold Me',
              interaction: mode,
              onLongPress: () => longPressCount++,
            ),
          ),
        );

        await tester.longPress(find.text('Hold Me'));
        await tester.pump();

        expect(longPressCount, 1);
      });

      testWidgets('fires onDoubleTap', (tester) async {
        int doubleTapCount = 0;

        await tester.pumpWidget(
          wrap(
            PrimaryButton(
              text: 'Double Tap',
              interaction: mode,
              onDoubleTap: () => doubleTapCount++,
            ),
          ),
        );

        final center = tester.getCenter(find.text('Double Tap'));
        await tester.tapAt(center);
        await tester.pump(const Duration(milliseconds: 50));
        await tester.tapAt(center);
        await tester.pump(kDoubleTapTimeout);

        expect(doubleTapCount, 1);
      });

      testWidgets('fires onSecondaryTap on secondary mouse click', (
        tester,
      ) async {
        int secondaryTapCount = 0;

        await tester.pumpWidget(
          wrap(
            PrimaryButton(
              text: 'Right Click',
              interaction: mode,
              onSecondaryTap: () => secondaryTapCount++,
            ),
          ),
        );

        final center = tester.getCenter(find.text('Right Click'));
        final pointer = TestPointer(1, PointerDeviceKind.mouse);
        await tester.sendEventToBinding(
          pointer.down(center, buttons: kSecondaryMouseButton),
        );
        await tester.pump();
        await tester.sendEventToBinding(pointer.up());
        await tester.pump();

        expect(secondaryTapCount, 1);
      });

      testWidgets('suppresses all callbacks when enabled is false', (
        tester,
      ) async {
        int calls = 0;

        await tester.pumpWidget(
          wrap(
            PrimaryButton(
              text: 'Disabled',
              interaction: mode,
              enabled: false,
              onTap: () => calls++,
              onTapDown: (_) => calls++,
              onTapUp: (_) => calls++,
              onTapCancel: () => calls++,
              onLongPress: () => calls++,
              onDoubleTap: () => calls++,
              onSecondaryTap: () => calls++,
            ),
          ),
        );

        final center = tester.getCenter(find.text('Disabled'));
        await tester.tapAt(center);
        await tester.pump(const Duration(milliseconds: 50));
        await tester.tapAt(center);
        await tester.pump(kDoubleTapTimeout);
        await tester.longPress(find.text('Disabled'));
        await tester.pump();

        final pointer = TestPointer(2, PointerDeviceKind.mouse);
        await tester.sendEventToBinding(
          pointer.down(center, buttons: kSecondaryMouseButton),
        );
        await tester.sendEventToBinding(pointer.up());
        await tester.pump();

        expect(calls, 0);
      });

      testWidgets('suppresses all callbacks when isLoading is true', (
        tester,
      ) async {
        int calls = 0;

        await tester.pumpWidget(
          wrap(
            PrimaryButton(
              text: 'Loading',
              interaction: mode,
              isLoading: true,
              onTap: () => calls++,
              onTapDown: (_) => calls++,
              onTapUp: (_) => calls++,
              onTapCancel: () => calls++,
              onLongPress: () => calls++,
              onDoubleTap: () => calls++,
              onSecondaryTap: () => calls++,
            ),
          ),
        );

        final center = tester.getCenter(find.byType(PrimaryButton));
        await tester.tapAt(center);
        await tester.pump(const Duration(milliseconds: 50));
        await tester.tapAt(center);
        await tester.pump(kDoubleTapTimeout);
        await tester.longPress(find.byType(PrimaryButton));
        await tester.pump();

        final pointer = TestPointer(3, PointerDeviceKind.mouse);
        await tester.sendEventToBinding(
          pointer.down(center, buttons: kSecondaryMouseButton),
        );
        await tester.sendEventToBinding(pointer.up());
        await tester.pump();

        expect(calls, 0);
      });

      testWidgets('handles null callbacks safely and stays non-interactive', (
        tester,
      ) async {
        await tester.pumpWidget(
          wrap(PrimaryButton(text: 'No Op', interaction: mode, onTap: null)),
        );

        await tester.tap(find.text('No Op'));
        await tester.pump();
        expect(find.text('No Op'), findsOneWidget);
      });

      testWidgets('supports focus, onFocusChange, and keyboard activation', (
        tester,
      ) async {
        final focusNode = FocusNode();
        addTearDown(focusNode.dispose);
        bool? focused;
        int tapCount = 0;

        await tester.pumpWidget(
          wrap(
            PrimaryButton(
              text: 'Keyboard',
              interaction: mode,
              focusNode: focusNode,
              autofocus: true,
              onFocusChange: (value) => focused = value,
              onTap: () => tapCount++,
            ),
          ),
        );
        await tester.pump();

        expect(focusNode.hasFocus, isTrue);
        expect(focused, isTrue);

        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pump();
        expect(tapCount, 1);
      });

      testWidgets('triggers onHover when mouse enters and exits', (
        tester,
      ) async {
        bool? hovered;

        await tester.pumpWidget(
          wrap(
            PrimaryButton(
              text: 'Hover',
              interaction: mode,
              onHover: (v) => hovered = v,
              onTap: () {},
            ),
          ),
        );

        final gesture = await tester.createGesture(
          kind: PointerDeviceKind.mouse,
        );
        addTearDown(gesture.removePointer);
        await gesture.addPointer(location: Offset.zero);
        await tester.pump();

        await gesture.moveTo(tester.getCenter(find.text('Hover')));
        await tester.pump();
        expect(hovered, isTrue);

        await gesture.moveTo(Offset.zero);
        await tester.pump();
        expect(hovered, isFalse);
      });
    });
  }

  group('Theme vs Per-button Interaction Override', () {
    testWidgets('uses theme interaction and allows per-button override', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrap(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PrimaryButton(text: 'From Theme', onTap: () {}),
              PrimaryButton(
                text: 'Override InkWell',
                interaction: CustomButtonInteraction.inkWell,
                onTap: () {},
              ),
            ],
          ),
          buttonTheme: const CustomButtonTheme(
            interaction: CustomButtonInteraction.gestureDetector,
          ),
        ),
      );

      expect(
        find.descendant(
          of: find.widgetWithText(PrimaryButton, 'From Theme'),
          matching: find.byType(InkWell),
        ),
        findsNothing,
      );
      expect(
        find.descendant(
          of: find.widgetWithText(PrimaryButton, 'Override InkWell'),
          matching: find.byType(InkWell),
        ),
        findsOneWidget,
      );
    });
  });
}
