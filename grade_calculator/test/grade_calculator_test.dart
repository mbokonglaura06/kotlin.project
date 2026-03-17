import 'package:grade_calculator/grade_calculator.dart';
import 'package:test/test.dart';

void main() {
  test('calculate', () {
    expect(calculate(), 42);
  });

  test('getLetterGrade returns expected grades', () {
    expect(getLetterGrade(95), 'A');
    expect(getLetterGrade(85), 'B');
    expect(getLetterGrade(75), 'C');
    expect(getLetterGrade(65), 'D');
    expect(getLetterGrade(55), 'E');
    expect(getLetterGrade(45), 'F');
  });

  test('circle area calculation matches expected value', () {
    final circle = Circle(3);
    expect(circle.area(), closeTo(28.2743338823, 1e-9));
  });

  test('drivable and flyable implementations run without throwing', () {
    final car = Car(120);
    expect(() => car.drive(), returnsNormally);

    final flyingCar = FlyingCar(200);
    expect(() => flyingCar.drive(), returnsNormally);
    expect(() => flyingCar.fly(), returnsNormally);
  });
}
