// Flutter UI Lab — Widget Test
// Roll No: 20k-1069 | Abdul Hadi Arbi

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_lab/main.dart';

void main() {
  testWidgets('Launcher page loads correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const FlutterLabApp());
    expect(find.text('Flutter UI Lab'), findsOneWidget);
    expect(find.text('Abdul Hadi Arbi'), findsOneWidget);
    expect(find.text('Roll No: 20k-1069'), findsOneWidget);
  });
}
