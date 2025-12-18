// lib/utils/data_processor.dart

import '../models/student.dart';
import '../models/university.dart';

class DataProcessor {
  // ===== Lists =====
  static List<int> filterEvenNumbers(List<int> numbers) {
    return numbers.where((n) => n.isEven).toList();
  }

  static Map<String, int> countWords(String text) {
    final cleaned = text
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-zа-яіїєґ0-9\s]'), ' ');

    final words = cleaned.split(RegExp(r'\s+')).where((w) => w.isNotEmpty);

    final result = <String, int>{};
    for (final w in words) {
      result[w] = (result[w] ?? 0) + 1;
    }
    return result;
  }

  static List<Map<String, dynamic>> sortStudentsByGPA(List<Student> students) {
    final sorted = List<Student>.from(students)
      ..sort((a, b) => b.gpa.compareTo(a.gpa));

    return sorted
        .map((s) => {
              'id': s.id,
              'name': s.fullName,
              'gpa': double.parse(s.gpa.toStringAsFixed(2)),
            })
        .toList();
  }

  // ===== Sets =====
  static Set<String> findCommonCourses(List<Student> students) {
    if (students.isEmpty) return {};

    Set<String> common = students.first.enrolledCourses.toSet();
    for (final s in students.skip(1)) {
      common = common.intersection(s.enrolledCourses.toSet());
    }
    return common;
  }

  // ===== Maps =====
  static Map<int, List<Student>> groupStudentsByYear(List<Student> students) {
    final result = <int, List<Student>>{};
    for (final s in students) {
      final year = s.birthDate.year;
      result.putIfAbsent(year, () => []);
      result[year]!.add(s);
    }
    return result;
  }

  static Map<String, double> calculateAverageGradesByCourse(
      List<Student> students) {
    final totals = <String, double>{};
    final counts = <String, int>{};

    for (final s in students) {
      s.grades.forEach((courseId, grade) {
        totals[courseId] = (totals[courseId] ?? 0) + grade;
        counts[courseId] = (counts[courseId] ?? 0) + 1;
      });
    }

    final result = <String, double>{};
    totals.forEach((courseId, total) {
      result[courseId] = total / (counts[courseId] ?? 1);
    });

    return result;
  }

  // ===== Complex report =====
  static List<Map<String, dynamic>> generateReport(University university) {
    final stats = university.generateStatistics();

    final topStudents = sortStudentsByGPA(university.students).take(3).toList();

    return [
      {
        'title': 'University stats',
        'data': stats,
      },
      {
        'title': 'Top 3 students by GPA',
        'data': topStudents,
      },
      {
        'title': 'Average grades by course',
        'data': calculateAverageGradesByCourse(university.students),
      },
    ];
  }
}
