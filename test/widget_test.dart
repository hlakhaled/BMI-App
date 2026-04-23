import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bmi_app/main.dart';

void main() {
  testWidgets('BMI flow opens the result screen', (WidgetTester tester) async {
    // Arrange
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    // Act
    await tester.pumpWidget(const MyApp());

    expect(find.text('BMI Calculator'), findsOneWidget);
    expect(find.text('Calculate BMI'), findsOneWidget);

    await tester.ensureVisible(find.text('Calculate BMI'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Calculate BMI'));
    await tester.pump();
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('BMI Results'), findsOneWidget);
    expect(find.text('NORMAL BMI'), findsOneWidget);
  });
}
