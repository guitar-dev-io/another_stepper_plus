// Regenerates the README screenshots. Run from the example directory:
//
//   flutter test --update-goldens tool/screenshots_test.dart

import 'dart:io';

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
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = boundary.toImageSync(pixelRatio: 2);
      addTearDown(image.dispose);
      await expectLater(
        image,
        matchesGoldenFile('../../screenshots/${demo.id}.png'),
      );
    });
  }

  testWidgets('the example app steps through every demo', (tester) async {
    await tester.pumpWidget(const ExampleApp());
    for (var i = 0; i < orderSteps.length; i++) {
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
    }
    expect(tester.takeException(), isNull);
  });
}
