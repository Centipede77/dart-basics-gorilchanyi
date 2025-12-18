// bin/task3_classes.dart

import '../lib/models/student.dart';
import '../lib/models/course.dart';
import '../lib/models/university.dart';

void main() {
  print('=== University Management System Demo ===');
  runUniversityDemo();
}

void runUniversityDemo() {
  // 1. Create university
  final university = University(name: 'Tech University');

  // 2. Create students
  final student1 = Student(
    id: 'S1',
    firstName: 'Ivan',
    lastName: 'Gorilchanyi',
    birthDate: DateTime(2002, 5, 10),
  );

  final student2 = Student(
    id: 'S2',
    firstName: 'Anna',
    lastName: 'Petrenko',
    birthDate: DateTime(2001, 3, 22),
  );

  university.addStudent(student1);
  university.addStudent(student2);

  // 3. Create professor
  final professor = Professor(
    id: 'P1',
    firstName: 'Oleh',
    lastName: 'Shevchenko',
    birthDate: DateTime(1980, 1, 15),
    department: 'Computer Science',
    salary: 2500,
  );

  university.professors.add(professor);

  // 4. Create courses
  final dartCourse = Course(
    id: 'C1',
    name: 'Dart Programming',
    description: 'Basics of Dart language',
    credits: 5,
    instructor: professor.fullName,
  );

  final oopCourse = Course(
    id: 'C2',
    name: 'Object-Oriented Programming',
    description: 'Advanced OOP concepts',
    credits: 6,
    instructor: professor.fullName,
    prerequisites: ['C1'],
  );

  university.courses.addAll([dartCourse, oopCourse]);

  // 5. Enroll students and add grades
  student1.enrollInCourse('C1');
  student1.addGrade('C1', 85);

  student2.enrollInCourse('C1');
  student2.addGrade('C1', 70);

  // 6. Output results
  print('\nStudents:');
  university.students.forEach(print);

  print('\nAvailable courses for Ivan:');
  university
      .getAvailableCoursesForStudent('S1')
      .forEach((course) => print(course.name));

  print('\nUniversity statistics:');
  print(university.generateStatistics());
}
