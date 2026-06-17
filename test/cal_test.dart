import 'package:flutter_test/flutter_test.dart';
import 'package:practice_project/calculator.dart';

void main()
{
  test('addition test',(){
    final calc =Calculator();
    expect(calc.add(2, 3), 5);
  });

  test('subtraction test',(){
    final cal = Calculator();
    expect(cal.subtract(5, 2), 3);

  });

}