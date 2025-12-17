// bin/task2_functions.dart

void main() {
  print('=== Dart Functions Demo ===');

  testBasicFunctions();
  testAdvancedFunctions();
  testFunctionalProgramming();
}

void testBasicFunctions() {
  print('\n--- Basic Functions ---');

  int sum = calculateSum(5, 7);
  print('Sum of 5 and 7 = $sum');

  double avg = calculateAverage([10.0, 20.0, 30.0]);
  print('Average = $avg');

  int fact = factorial(5);
  print('Factorial of 5 = $fact');

  int fib = fibonacci(7);
  print('Fibonacci(7) = $fib');
}

void testAdvancedFunctions() {
  print('\n--- Optional & Named Parameters ---');

  String name1 = formatName('Ivan', 'Gorilchanyi');
  String name2 = formatName('Ivan', 'Gorilchanyi', middleName: 'Petrovych');
  String name3 = formatName(
    'Ivan',
    'Gorilchanyi',
    uppercase: true,
  );

  print(name1);
  print(name2);
  print(name3);
}

void testFunctionalProgramming() {
  print('\n--- Functional Programming ---');

  List<int> numbers = [1, 2, 3, 4, 5];

  List<int> squares = numbers.map((n) => n * n).toList();
  print('Squares: $squares');

  List<int> evenNumbers = numbers.where((n) => n.isEven).toList();
  print('Even numbers: $evenNumbers');

  int sum = numbers.fold(0, (prev, element) => prev + element);
  print('Sum using fold = $sum');

  int multiplier = 2;
  List<int> multiplied = numbers.map((n) {
    return n * multiplier;
  }).toList();

  print('Multiplied by $multiplier: $multiplied');
}

// ===== FUNCTIONS IMPLEMENTATION =====

int calculateSum(int a, int b) {
  return a + b;
}

double calculateAverage(List<double> numbers) {
  double total = 0;

  for (double n in numbers) {
    total += n;
  }

  return total / numbers.length;
}

String formatName(
  String firstName,
  String lastName, {
  String? middleName,
  bool uppercase = false,
}) {
  String fullName = middleName == null
      ? '$firstName $lastName'
      : '$firstName $middleName $lastName';

  return uppercase ? fullName.toUpperCase() : fullName;
}

int factorial(int n) {
  if (n <= 1) {
    return 1;
  }
  return n * factorial(n - 1);
}

int fibonacci(int n) {
  if (n <= 1) {
    return n;
  }
  return fibonacci(n - 1) + fibonacci(n - 2);
}
