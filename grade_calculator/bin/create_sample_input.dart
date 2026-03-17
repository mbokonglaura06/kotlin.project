import 'dart:io';
import 'package:excel/excel.dart';

void main() {
  const fileName = 'input.xlsx';
  final excel = Excel.createExcel();
  final sheet = excel['Sheet1'];

  sheet.appendRow(['Student Name', 'Mark']);
  sheet.appendRow(['Alice', 92]);
  sheet.appendRow(['Bob', 78]);
  sheet.appendRow(['Charlie', 55]);
  sheet.appendRow(['Diana', 43]);

  final bytes = excel.save();
  if (bytes == null) {
    stderr.writeln('Failed to generate $fileName');
    exit(1);
  }

  File(fileName)
    ..createSync(recursive: true)
    ..writeAsBytesSync(bytes);

  print('Generated $fileName with sample data.');
}
