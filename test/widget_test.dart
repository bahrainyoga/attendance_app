import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:attendance_app/widgets/custom_button.dart';

void main() {
  testWidgets('CustomButton renders text correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButton(
            text: 'Masuk',
            onPressed: () {},
          ),
        ),
      ),
    );

    expect(find.text('Masuk'), findsOneWidget);
  });
}
