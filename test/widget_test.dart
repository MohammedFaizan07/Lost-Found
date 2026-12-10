// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lost_and_found/main.dart';
import 'package:lost_and_found/features/reports/report_lost_screen.dart';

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

  testWidgets('Both report actions open the report form and date picker', (
    tester,
  ) async {
    for (final action in ['Report Lost', 'Report']) {
      await tester.pumpWidget(const LostandFound());
      await tester.pumpAndSettle();

      await tester.tap(find.text(action));
      await tester.pumpAndSettle();

      expect(find.text('Report Lost Item'), findsOneWidget);
      expect(tester.takeException(), isNull);

      final dateField = find.ancestor(
        of: find.text('Lost Date'),
        matching: find.byType(TextFormField),
      );
      await tester.ensureVisible(dateField);
      await tester.tap(dateField);
      await tester.pumpAndSettle();
      expect(find.text('Cancel'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Nearby Lost Items'), findsOneWidget);
    }
  });

  testWidgets('Report form validates and accepts item details', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ReportLostScreen()));
    await tester.pumpAndSettle();

    final submit = find.text('Submit Lost Report');
    await tester.ensureVisible(submit);
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(find.text('Please enter item name'), findsOneWidget);
    expect(find.text('Please select a category'), findsOneWidget);
    expect(find.text('Please select lost date'), findsOneWidget);

    Finder field(String label) => find.ancestor(
      of: find.text(label),
      matching: find.byType(TextFormField),
    );

    for (final entry in {
      'Item Name': 'Black wallet',
      'Description': 'Leather wallet',
      'Lost Location': 'College campus',
    }.entries) {
      await tester.ensureVisible(field(entry.key));
      await tester.enterText(field(entry.key), entry.value);
    }

    tester.testTextInput.hide();
    final category = find.ancestor(
      of: find.text('Category'),
      matching: find.byType(DropdownButtonFormField<String>),
    );
    await tester.ensureVisible(category);
    await tester.tap(category);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Wallets and Purses').last);
    await tester.pumpAndSettle();

    await tester.ensureVisible(field('Lost Date'));
    await tester.tap(field('Lost Date'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(submit);
    await tester.tap(submit);
    await tester.pump();
    expect(find.text('Lost report submitted successfully!'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Report Found opens the shared form and submits found details', (
    tester,
  ) async {
    await tester.pumpWidget(const LostandFound());
    await tester.tap(find.text('Report Found'));
    await tester.pumpAndSettle();
    expect(find.text('Report Found Item'), findsOneWidget);
    expect(find.text('You found something?'), findsOneWidget);
    expect(find.text('Item details'), findsOneWidget);

    final submit = find.text('Submit Found Report');
    await tester.ensureVisible(submit);
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(find.text('Please select found date'), findsOneWidget);
    expect(find.text('Please enter found location'), findsOneWidget);

    Finder field(String label) => find.ancestor(
      of: find.text(label),
      matching: find.byType(TextFormField),
    );

    for (final entry in {
      'Item Name': 'Found wallet',
      'Description': 'x' * 201,
      'Found Location': 'College campus',
    }.entries) {
      await tester.ensureVisible(field(entry.key));
      await tester.enterText(field(entry.key), entry.value);
    }
    final description = find.descendant(
      of: field('Description'),
      matching: find.byType(EditableText),
    );
    expect(
      tester.widget<EditableText>(description).controller.text.length,
      200,
    );

    tester.testTextInput.hide();
    final category = find.ancestor(
      of: find.text('Category'),
      matching: find.byType(DropdownButtonFormField<String>),
    );
    await tester.ensureVisible(category);
    await tester.tap(category);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Wallets and Purses').last);
    await tester.pumpAndSettle();

    await tester.ensureVisible(field('Found Date'));
    await tester.tap(field('Found Date'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(submit);
    await tester.tap(submit);
    await tester.pump();
    expect(find.text('Found report submitted successfully!'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Nearby Lost Items'), findsOneWidget);
  });

  testWidgets('Report form remains scrollable on a small screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: ReportLostScreen()));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Submit Lost Report'));
    await tester.pumpAndSettle();

    expect(find.text('Submit Lost Report'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
