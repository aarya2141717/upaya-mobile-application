import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:upaya/app.dart';

void main() {
  testWidgets('UPAYA application loads successfully', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const UpayaApp());

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.text('UPAYA'), findsOneWidget);
  });
}
