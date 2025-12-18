// bin/task5_async.dart

import 'dart:convert';
import 'dart:io';

import '../lib/models/student.dart';

void main() async {
  print('=== Dart Async Programming Demo ===');

  await demonstrateFutures();
  await demonstrateStreams();
  await demonstrateFileOperations();
}

// Симуляція "API"
Future<String> fetchStudentData(String studentId) async {
  await Future.delayed(const Duration(seconds: 1));
  final fakeJson = {
    'id': studentId,
    'firstName': 'Ivan',
    'lastName': 'Gorilchanyi',
    'birthDate': DateTime(2002, 5, 10).toIso8601String(),
    'enrolledCourses': ['C1'],
    'grades': {'C1': 85.0}
  };
  return jsonEncode(fakeJson);
}

Future<List<Student>> loadStudentsFromFile(String filename) async {
  final file = File(filename);

  if (!await file.exists()) {
    return [];
  }

  final content = await file.readAsString();
  final decoded = jsonDecode(content);

  final list = (decoded as List).cast<Map<String, dynamic>>();
  return list.map(Student.fromJson).toList();
}

Future<void> saveStudentsToFile(List<Student> students, String filename) async {
  final file = File(filename);

  final data = students.map((s) => s.toJson()).toList();
  final jsonText = const JsonEncoder.withIndent('  ').convert(data);

  await file.writeAsString(jsonText);
}

Stream<Student> studentStream() async* {
  for (int i = 1; i <= 3; i++) {
    await Future.delayed(const Duration(milliseconds: 400));
    yield Student(
      id: 'S$i',
      firstName: 'Student',
      lastName: '$i',
      birthDate: DateTime(2000 + i, 1, 1),
    );
  }
}

Future<void> demonstrateFutures() async {
  print('\n--- Futures ---');

  try {
    final json1 = await fetchStudentData('S100');
    final json2 = await fetchStudentData('S101');

    final results = await Future.wait([Future.value(json1), Future.value(json2)]);
    print('Fetched ${results.length} JSON payloads');

    final student1 = Student.fromJson(jsonDecode(results[0]));
    final student2 = Student.fromJson(jsonDecode(results[1]));

    print(student1);
    print(student2);
  } catch (e) {
    print('Future error: $e');
  }
}

Future<void> demonstrateStreams() async {
  print('\n--- Streams ---');

  await for (final s in studentStream()) {
    print('Stream student: ${s.fullName} (id=${s.id})');
  }
}

Future<void> demonstrateFileOperations() async {
  print('\n--- File I/O (JSON) ---');

  // Файл збережемо в корені проєкту (на диску D:)
  const filename = 'students.json';

  final students = [
    Student(
      id: 'S1',
      firstName: 'Ivan',
      lastName: 'Gorilchanyi',
      birthDate: DateTime(2002, 5, 10),
      enrolledCourses: ['C1'],
      grades: {'C1': 85.0},
    ),
    Student(
      id: 'S2',
      firstName: 'Anna',
      lastName: 'Petrenko',
      birthDate: DateTime(2001, 3, 22),
      enrolledCourses: ['C1'],
      grades: {'C1': 70.0},
    ),
  ];

  await saveStudentsToFile(students, filename);
  print('Saved to file: $filename');

  final loaded = await loadStudentsFromFile(filename);
  print('Loaded ${loaded.length} students from file:');
  for (final s in loaded) {
    print(' - $s');
  }
}
