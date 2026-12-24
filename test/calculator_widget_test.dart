
import 'package:ai39b/calculator_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {

  group("calculator test", () {testWidgets('given calculator screen when two numbers are given, then added, then return sum',(WidgetTester tester) async {

        await tester.pumpWidget(MaterialApp(home: CalculatorScreen(),),);

        await tester.enterText(find.byKey(Key("num1")), '10');
        await tester.enterText(find.byKey(Key("num2")), '15');

        await tester.tap(find.byKey(Key("btn")));
        await tester.pump();

        expect(find.text('Sum: 25'), findsOneWidget);
      },
    );
  });
}
