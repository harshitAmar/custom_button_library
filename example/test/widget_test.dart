import 'package:custom_button_library/custom_button_library.dart';
import 'package:example/main.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Showcase app renders variants and logs interactions', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ButtonShowcaseApp());

    expect(find.text('Custom Button Library Showcase'), findsOneWidget);
    expect(find.text('tap: 0'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Interact With Me'), 200);
    await tester.pump(const Duration(milliseconds: 250));
    await tester.tap(find.text('Interact With Me'));
    await tester.pump(kDoubleTapTimeout);
    await tester.pump();

    expect(find.text('tap: 1'), findsOneWidget);

    // Switch interaction mode to GestureDetector at runtime.
    await tester.scrollUntilVisible(find.text('GestureDetector'), -200);
    await tester.pump(const Duration(milliseconds: 250));
    await tester.tap(find.text('GestureDetector'));
    await tester.pump(const Duration(milliseconds: 250));

    await tester.scrollUntilVisible(find.text('Interact With Me'), 200);
    await tester.pump(const Duration(milliseconds: 250));

    final playgroundButton = tester.widget<PrimaryButton>(
      find.byWidgetPredicate(
        (w) => w is PrimaryButton && w.text == 'Interact With Me',
      ),
    );
    expect(playgroundButton.text, 'Interact With Me');

    await tester.tap(find.text('Interact With Me'));
    await tester.pump(kDoubleTapTimeout);
    await tester.pump();

    expect(find.text('tap: 2'), findsOneWidget);
  });
}
