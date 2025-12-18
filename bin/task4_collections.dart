// bin/task4_collections.dart

import '../lib/models/student.dart';
import '../lib/models/course.dart';
import '../lib/models/university.dart';
import '../lib/utils/data_processor.dart';

void main() {
  print('=== Dart Collections & Data Processing Demo ===');

  demonstrateLists();
  demonstrateSets();
  demonstrateMaps();
  demonstrateAdvancedOperations();
}

void demonstrateLists() {
  print('\n--- Lists ---');

  final numbers = [1, 2, 3, 4, 5, 6];
  print('Numbers: $numbers');

  final even = DataProcessor.filterEvenNumbers(numbers);
  print('Even numbers: $even');

  final squares = numbers.map((n) => n * n).toList();
  print('Squares (map): $squares');

  final sum = numbers.fold(0, (prev, el) => prev + el);
  print('Sum (fold): $sum');
}

void demonstrateSets() {
  print('\n--- Sets ---');

  final a = {'dart', 'flutter', 'git'};
  final b = {'flutter', 'android', 'git'};

  print('A: $a');
  print('B: $b');
  print('Union: ${a.union(b)}');
  print('Intersection: ${a.intersection(b)}');
}

void demonstrateMaps() {
  print('\n--- Maps ---');

  final text = 'Dart is fun. Dart is fast!';
  final counts = DataProcessor.countWords(text);

  print('Text: $text');
  print('Word counts: $counts');
}

void demonstrateAdvancedOperations() {
  print('\n--- Advanced Operations (University report) ---');

  final uni = University(name: 'Tech University');

  final professor = Professor(
    id: 'P1',
    firstName: 'Oleh',
    lastName: 'Shevchenko',
    birthDate: DateTime(1980, 1, 15),
    department: 'CS',
    salary: 2500,
  );

  uni.professors.add(professor);

  uni.courses.addAll([
    Course(
      id: 'C1',
      name: 'Dart',
      description: 'Dart basics',
      credits: 5,
      instructor: professor.fullName,
    ),
    Course(
      id: 'C2',
      name: 'OOP',
      description: 'OOP basics',
      credits: 6,
      instructor: professor.fullName,
      prerequisites: ['C1'],
    ),
  ]);

  final s1 = Student(
    id: 'S1',
    firstName: 'Ivan',
    lastName: 'Gorilchanyi',
    birthDate: DateTime(2002, 5, 10),
  )..addGrade('C1', 85);

  final s2 = Student(
    id: 'S2',
    firstName: 'Anna',
    lastName: 'Petrenko',
    birthDate: DateTime(2001, 3, 22),
  )..addGrade('C1', 70);

  final s3 = Student(
    id: 'S3',
    firstName: 'Maksym',
    lastName: 'Bondar',
    birthDate: DateTime(2003, 11, 2),
  )..addGrade('C1', 95);

  uni.addStudent(s1);
  uni.addStudent(s2);
  uni.addStudent(s3);

  final report = DataProcessor.generateReport(uni);

  for (final section in report) {
    print('\n${section['title']}:');
    print(section['data']);
  }
}
