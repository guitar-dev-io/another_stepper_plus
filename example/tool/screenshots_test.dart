// Regenerates the README screenshots. Run from the example directory:
//
//   flutter test --update-goldens tool/screenshots_test.dart

import 'dart:io';

import 'package:another_stepper_plus_example/checkout_page.dart';
import 'package:another_stepper_plus_example/delivery_page.dart';
import 'package:another_stepper_plus_example/main.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<void> _loadFont(String family, List<String> files) async {
  final root = Platform.environment['FLUTTER_ROOT']!;
  final loader = FontLoader(family);
  for (final file in files) {
    final bytes = File(
      '$root/bin/cache/artifacts/material_fonts/$file',
    ).readAsBytesSync();
    loader.addFont(Future.value(ByteData.sublistView(bytes)));
  }
  await loader.load();
}

Future<void> _capture(GlobalKey key, String name) async {
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final image = boundary.toImageSync(pixelRatio: 2);
  addTearDown(image.dispose);
  await expectLater(image, matchesGoldenFile('../../screenshots/$name.png'));
}

/// Shows [page] on a phone sized screen and returns the key to capture.
Future<GlobalKey> _pumpPhone(WidgetTester tester, Widget page) async {
  tester.view.physicalSize = const Size(390, 760);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final key = GlobalKey();
  await tester.pumpWidget(
    RepaintBoundary(
      key: key,
      child: MaterialApp(debugShowCheckedModeBanner: false, home: page),
    ),
  );
  return key;
}

void main() {
  setUpAll(() async {
    await _loadFont('Roboto', [
      'Roboto-Regular.ttf',
      'Roboto-Italic.ttf',
      'Roboto-Medium.ttf',
      'Roboto-Bold.ttf',
    ]);
    await _loadFont('MaterialIcons', ['MaterialIcons-Regular.otf']);
  });

  for (final demo in demos) {
    testWidgets(demo.id, (tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final key = GlobalKey();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: RepaintBoundary(
                key: key,
                child: ColoredBox(
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: demo.build(1),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await _capture(key, demo.id);
    });
  }

  testWidgets('delivery', (tester) async {
    final key = await _pumpPhone(tester, const DeliveryPage());
    for (var i = 0; i < 3; i++) {
      await tester.tap(find.text('Simulate next update'));
      await tester.pumpAndSettle();
    }
    await _capture(key, 'delivery');
  });

  testWidgets('checkout', (tester) async {
    final key = await _pumpPhone(tester, const CheckoutPage());
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'Sam Lee');
    await tester.enterText(find.byType(TextFormField).last, '1 Main Street');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await _capture(key, 'checkout');
  });
}
