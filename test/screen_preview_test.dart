import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:neighborhood_quest/core/theme/app_theme.dart';
import 'package:neighborhood_quest/ui/approval_screen.dart';
import 'package:neighborhood_quest/ui/create_screen.dart';
import 'package:neighborhood_quest/ui/detail_screen.dart';
import 'package:neighborhood_quest/ui/home_screen.dart';
import 'package:neighborhood_quest/ui/records_screen.dart';
import 'package:neighborhood_quest/ui/tracking_screen.dart';

const _screen = String.fromEnvironment('SCREEN');

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final pretendard = FontLoader('Pretendard')
      ..addFont(rootBundle.load('assets/fonts/Pretendard-Regular.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Pretendard-Medium.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Pretendard-SemiBold.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Pretendard-Bold.ttf'));
    final lucide = FontLoader('packages/lucide_icons_flutter/Lucide')
      ..addFont(rootBundle.load('packages/lucide_icons_flutter/assets/lucide.ttf'));
    await pretendard.load();
    await lucide.load();
  });

  final screens = <String, Widget>{
    '01-home': const HomeScreen(),
    '02-detail': const DetailScreen(),
    '03-tracking': const TrackingScreen(),
    '04-records': const RecordsScreen(),
    '05-create': const CreateScreen(),
    '06-approval': const ApprovalScreen(),
  };

  for (final entry in screens.entries) {
    testWidgets('시안 ${entry.key}', (tester) async {
      tester.view.devicePixelRatio = 1;
      await tester.binding.setSurfaceSize(const Size(390, 844));
      await tester.pumpWidget(
        MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          home: entry.value,
        ),
      );
      await tester.pump();
      final exception = tester.takeException();
      if (exception != null) {
        fail('$exception');
      }
      final element = tester.element(find.byType(entry.value.runtimeType));
      var renderObject = element.renderObject!;
      while (!renderObject.isRepaintBoundary) {
        renderObject = renderObject.parent!;
      }
      final layer = renderObject.debugLayer! as OffsetLayer;
      final image = layer.toImageSync(renderObject.paintBounds);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      final file = File('screenshots/${entry.key}.png');
      file.parent.createSync(recursive: true);
      file.writeAsBytesSync(bytes!.buffer.asUint8List());
    }, skip: _screen != entry.key, timeout: const Timeout(Duration(seconds: 8)));
  }
}
