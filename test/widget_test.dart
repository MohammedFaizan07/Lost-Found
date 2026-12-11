// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lost_and_found/main.dart';
import 'package:lost_and_found/features/reports/item_details_screen.dart';
import 'package:lost_and_found/features/reports/report_screen.dart';
import 'package:lost_and_found/shared/models/item_report.dart';

void main() {
  testWidgets('Explore opens My Reports and filters by type', (tester) async {
    await tester.pumpWidget(const LostandFound());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    expect(find.text('My Reports'), findsOneWidget);
    expect(find.text('Black Wallet'), findsOneWidget);
    expect(find.text('Boat Headphones'), findsOneWidget);
    expect(find.text('College ID Card'), findsOneWidget);

    await tester.tap(find.text('Found').last);
    await tester.pumpAndSettle();
    expect(find.text('Boat Headphones'), findsOneWidget);
    expect(find.text('Black Wallet'), findsNothing);
    expect(find.text('Recovered'), findsOneWidget);

    await tester.tap(find.text('Lost').last);
    await tester.pumpAndSettle();
    expect(find.text('Black Wallet'), findsOneWidget);
    expect(find.text('Boat Headphones'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Item details show lost and found items', (tester) async {
    for (final type in ['Lost', 'Found']) {
      await tester.pumpWidget(
        MaterialApp(
          home: ItemDetailsScreen(
            item: ItemReport(
              itemName: 'Black Wallet',
              category: 'Wallets and Purses',
              description: 'Leather wallet with a red stripe',
              location: 'College Campus',
              date: '10/12/2026',
              reportType: type,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Black Wallet'), findsOneWidget);
      expect(find.text(type.toUpperCase()), findsOneWidget);
      expect(find.text('$type at'), findsOneWidget);
      expect(find.text('College Campus'), findsOneWidget);
      expect(find.text('10/12/2026'), findsOneWidget);
      expect(find.text('Leather wallet with a red stripe'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });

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
    await tester.pumpWidget(
      const MaterialApp(home: ReportScreen(type: ReportType.lost)),
    );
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

    await tester.pumpWidget(
      const MaterialApp(home: ReportScreen(type: ReportType.lost)),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Submit Lost Report'));
    await tester.pumpAndSettle();

    expect(find.text('Submit Lost Report'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Photo can be added, changed source, and removed', (
    tester,
  ) async {
    final sources = <ImageSource>[];
    final pixel = base64Decode(
      'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR4nGP4z8DwHwAFAAH/q842iQAAAABJRU5ErkJggg==',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: ReportScreen(
          type: ReportType.found,
          pickImage: (source) async {
            sources.add(source);
            return XFile.fromData(pixel, name: 'item.png');
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add a photo'));
    await tester.pumpAndSettle();
    expect(find.text('Take a Photo'), findsOneWidget);
    expect(find.text('Choose from Gallery'), findsOneWidget);

    await tester.tap(find.text('Choose from Gallery'));
    await tester.pumpAndSettle();
    expect(sources, [ImageSource.gallery]);
    expect(find.byType(Image), findsOneWidget);
    expect(find.text('Add a photo'), findsNothing);

    await tester.tap(find.text('Change photo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Take a Photo'));
    await tester.pumpAndSettle();
    expect(sources, [ImageSource.gallery, ImageSource.camera]);

    await tester.tap(find.byTooltip('Remove photo'));
    await tester.pumpAndSettle();
    expect(find.text('Add a photo'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
