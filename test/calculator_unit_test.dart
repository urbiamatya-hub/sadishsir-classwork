
import 'package:ai39b/calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group("calculator test", () {
    test("given two numbers when adding, then return sum", () {
      final calculator = Calculator();

      int result = calculator.add(7, 12);

      expect(result, 19);
    });
  });
}
