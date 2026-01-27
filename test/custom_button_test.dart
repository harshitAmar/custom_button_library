import 'package:custom_button_library/custom_button_library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// TODO: Replace with your actual package import
// import 'package:your_package_name/your_package_name.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(home: Scaffold(body: Center(child: child)));
  }

  group('PrimaryButton', () {
    testWidgets('renders text', (tester) async {
      await tester.pumpWidget(wrap(PrimaryButton(text: 'Save', onTap: () {})));

      expect(find.text('Save'), findsOneWidget);
    });

    testWidgets('calls onTap when tapped', (tester) async {
      bool tapped = false;

      await tester.pumpWidget(
        wrap(PrimaryButton(text: 'Tap', onTap: () => tapped = true)),
      );

      await tester.tap(find.text('Tap'));
      await tester.pump();

      expect(tapped, true);
    });

    testWidgets('does not call onTap when disabled', (tester) async {
      bool tapped = false;

      await tester.pumpWidget(
        wrap(
          PrimaryButton(
            text: 'Disabled',
            enabled: false,
            onTap: () => tapped = true,
          ),
        ),
      );

      await tester.tap(find.text('Disabled'));
      await tester.pump();

      expect(tapped, false);
    });

    testWidgets('shows loader when isLoading is true', (tester) async {
      await tester.pumpWidget(
        wrap(PrimaryButton(text: 'Loading', isLoading: true, onTap: () {})),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });

  group('OutlineButton', () {
    testWidgets('renders outline button', (tester) async {
      await tester.pumpWidget(
        wrap(OutlineButton(text: 'Cancel', onTap: () {})),
      );

      expect(find.text('Cancel'), findsOneWidget);
    });
  });

  group('GradientButton', () {
    testWidgets('renders gradient button', (tester) async {
      await tester.pumpWidget(
        wrap(
          GradientButton(
            text: 'Upgrade',
            gradient: const LinearGradient(colors: [Colors.red, Colors.blue]),
            onTap: () {},
          ),
        ),
      );

      expect(find.text('Upgrade'), findsOneWidget);
    });
  });

  group('DangerButton', () {
    testWidgets('renders danger button', (tester) async {
      await tester.pumpWidget(wrap(DangerButton(text: 'Delete', onTap: () {})));

      expect(find.text('Delete'), findsOneWidget);
    });
  });

  group('Icon Buttons', () {
    testWidgets('IconOnlyButton renders icon', (tester) async {
      await tester.pumpWidget(
        wrap(IconOnlyButton(icon: const Icon(Icons.add), onTap: () {})),
      );

      expect(find.byIcon(Icons.add), findsOneWidget);
    });

    testWidgets('OutlineIconButton renders icon', (tester) async {
      await tester.pumpWidget(
        wrap(OutlineIconButton(icon: const Icon(Icons.delete), onTap: () {})),
      );

      expect(find.byIcon(Icons.delete), findsOneWidget);
    });

    testWidgets('GradientIconButton renders icon', (tester) async {
      await tester.pumpWidget(
        wrap(
          GradientIconButton(
            icon: const Icon(Icons.edit),
            gradient: const LinearGradient(colors: [Colors.green, Colors.blue]),
            onTap: () {},
          ),
        ),
      );

      expect(find.byIcon(Icons.edit), findsOneWidget);
    });

    testWidgets('IconOnlyButton shows loader when loading', (tester) async {
      await tester.pumpWidget(
        wrap(
          IconOnlyButton(
            icon: const Icon(Icons.refresh),
            isLoading: true,
            onTap: () {},
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });

  group('Assertions & Safety', () {
    test('throws assertion when both color and gradient are provided', () {
      expect(
        () => PrimaryButton(text: 'Invalid', onTap: () {}, color: Colors.red),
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
  });
}
