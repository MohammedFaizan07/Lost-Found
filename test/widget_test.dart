// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lost_and_found/main.dart';

void main() {
  testWidgets('Home screen renders key actions', (WidgetTester tester) async {
    await tester.pumpWidget(const LostandFound());

    expect(find.text('Alex Morgan'), findsOneWidget);
    expect(find.text('Nearby Lost Items'), findsOneWidget);
    expect(find.text('Report Lost'), findsOneWidget);
    expect(find.text('AI Match'), findsNothing);
    expect(find.text('Scan'), findsNothing);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Messages'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.byIcon(Icons.home_rounded), findsOneWidget);
    expect(find.byIcon(Icons.add_rounded), findsOneWidget);
  });

  testWidgets('Nearby items display their bundled photos', (tester) async {
    await tester.pumpWidget(const LostandFound());
    await tester.ensureVisible(find.text('Nearby Lost Items'));
    await tester.pumpAndSettle();

    for (final asset in [
      'assets/images/earbuds.jpg',
      'assets/images/silver_ring.jpg',
    ]) {
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is Image &&
              widget.image is AssetImage &&
              (widget.image as AssetImage).assetName == asset,
        ),
        findsOneWidget,
      );
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('Profile photo is displayed', (tester) async {
    await tester.pumpWidget(const LostandFound());
    await tester.pumpAndSettle();

    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'assets/images/profile.jpg',
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}
