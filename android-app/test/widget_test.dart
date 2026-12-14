import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:keyboard_aksara_jawa_app/main.dart';

void main() {
  testWidgets('tombol ha menyisipkan aksara dan alihkan Latin bekerja', (tester) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(1080, 3200);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const KeyboardAksaraJawaApp());
    await tester.pump();
    expect(find.text('Keyboard Aksara Jawa'), findsOneWidget);
    await tester.tap(find.text('ha'));
    await tester.pump();
    final field = tester.widget<TextField>(find.byType(TextField).first);
    expect(field.controller!.text, 'ꦲ');
    await tester.enterText(find.byType(TextField).last, 'sampun');
    await tester.tap(find.text('Alihkan'));
    await tester.pump();
    expect(field.controller!.text.endsWith('ꦱꦩ꧀ꦥꦸꦤ꧀'), true);
    await tester.tap(find.text('Swara'));
    await tester.pump();
    expect(find.text('ꦄ'), findsOneWidget);
  });
}
