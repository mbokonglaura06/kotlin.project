import 'dart:io';
import 'package:excel/excel.dart';

// Simple helper function used by the unit test.
int calculate() => 42;

// Helper function to calculate the letter grade
String getLetterGrade(double mark) {
  if (mark >= 90) return 'A';
  if (mark >= 80) return 'B';
  if (mark >= 70) return 'C';
  if (mark >= 60) return 'D';
  if (mark >= 50) return 'E';
  return 'F';
}

/// A minimal interface / abstract class representing something that can be driven.
abstract class Drivable {
  int get maxSpeed;
  void drive();
}

/// A basic implementation of [Drivable].
class Car implements Drivable {
  @override
  final int maxSpeed;

  Car(this.maxSpeed);

  @override
  void drive() {
    print('Driving at max $maxSpeed km/h');
  }
}

/// Another interface-style contract.
abstract class Flyable {
  void fly();
}

/// Demonstrates implementing multiple interfaces.
class FlyingCar implements Drivable, Flyable {
  @override
  final int maxSpeed;

  FlyingCar(this.maxSpeed);

  @override
  void drive() {
    print('Driving at max $maxSpeed km/h');
  }

  @override
  void fly() {
    print('Flying at $maxSpeed km/h');
  }
}

/// Abstract classes can contain both abstract and concrete members.
abstract class Shape {
  double area();

  String description() => 'This is a shape';
}

class Circle extends Shape {
  final double radius;

  Circle(this.radius);

  @override
  double area() => 3.141592653589793 * radius * radius;
}

/// Abstract properties (getters) must be implemented by subclasses.
abstract class Vehicle {
  int get wheels;
}

class CarWithWheels extends Vehicle {
  @override
  final int wheels;

  CarWithWheels(this.wheels);
}

/// Demonstrates filtering, transforming, and iterating a list using lambda expressions.
void demoCollectionOperators() {
  var numbers = [1, 4, 7, 3, 9, 2, 8];

  print('Original numbers: $numbers');
  print('Numbers > 5, squared:');

  numbers
      .where((it) => it > 5) // Keep numbers > 5
      .map((it) => it * it) // Square each remaining number
      .forEach((it) => print('  $it')); // Print results
}

void main(List<String> args) {
  if (args.contains('--demo')) {
    print('=== Dart OOP & Lambda demo ===');

    final car = Car(180);
    car.drive();

    final flyingCar = FlyingCar(250);
    flyingCar.drive();
    flyingCar.fly();

    final circle = Circle(3);
    print('Circle area (r=3): ${circle.area()}');
    print(circle.description());

    final carWithWheels = CarWithWheels(4);
    print('CarWithWheels has ${carWithWheels.wheels} wheels');

    demoCollectionOperators();
    return;
  }

  final inputFile = 'input.xlsx';
  final outputFile = 'output.xlsx';

  // 1. Check if the input file exists
  if (!File(inputFile).existsSync()) {
    print('Error: Could not find "$inputFile".');
    print('Please create an Excel file named "$inputFile" in the main folder');
    print('with Column A: "Student Name" and Column B: "Mark".');
    return;
  }

  print('Reading $inputFile...');

  // 2. Read the input Excel file
  var bytes = File(inputFile).readAsBytesSync();
  var excel = Excel.decodeBytes(bytes);

  // 3. Create the output Excel file and its main sheet
  var outExcel = Excel.createExcel();
  Sheet outSheet = outExcel['Grades'];
  outExcel.setDefaultSheet('Grades');

  // Add the header row to our new file
  outSheet.appendRow(['Student Name', 'Letter Grade']);

  // 4. Process the data
  // Assuming data is on the first sheet of the input file
  var sheetName = excel.tables.keys.first;
  var sheet = excel.tables[sheetName]!;

  bool isHeader = true;

  for (var row in sheet.rows) {
    // Skip the first row (headers like "Name", "Mark")
    if (isHeader) {
      isHeader = false;
      continue;
    }

    // Skip empty rows
    if (row.isEmpty || row[0] == null || row[1] == null) continue;

    // Extract Name
    String studentName = row[0]!.value.toString();

    // Extract Mark and parse it safely to a double
    double studentMark = 0.0;
    var markValue = row[1]!.value.toString();
    studentMark = double.tryParse(markValue) ?? 0.0;

    // Calculate Grade
    String letterGrade = getLetterGrade(studentMark);

    // Write to output sheet
    outSheet.appendRow([studentName, letterGrade]);
  }

  // 5. Save the output file
  print('Calculating grades...');
  var fileBytes = outExcel.save();

  if (fileBytes != null) {
    File(outputFile)
      ..createSync(recursive: true)
      ..writeAsBytesSync(fileBytes);
    print('Success! Grades have been calculated and saved to "$outputFile".');
  } else {
    print('Error saving the output file.');
  }
}
