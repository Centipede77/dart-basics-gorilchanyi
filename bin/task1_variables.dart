// bin/task1_variables.dart

void main() {
  print('=== Dart Variables & Types Demo ===');

  demonstrateNumbers();
  demonstrateStrings();
  demonstrateBooleans();
  demonstrateCollections();
  demonstrateNullSafety();
}

void demonstrateNumbers() {
  print('\n--- Numbers ---');

  int a = 10;
  double b = 3.5;
  num c = a + b;

  print('int a = $a');
  print('double b = $b');
  print('num c = a + b = $c');

  int parsed = int.parse('42');
  double converted = a.toDouble();

  print('Parsed int: $parsed');
  print('Converted to double: $converted');
}

void demonstrateStrings() {
  print('\n--- Strings ---');

  String name = 'Dart';
  String message = 'Hello, $name!';
  String multiLine = '''
This is
a multi-line
string
''';

  print(message);
  print(multiLine);
  print('Uppercase: ${name.toUpperCase()}');
}

void demonstrateBooleans() {
  print('\n--- Booleans ---');

  bool isDartFun = true;
  int x = 5;
  int y = 10;

  print('isDartFun: $isDartFun');
  print('x < y: ${x < y}');
  print('x == y: ${x == y}');
}

void demonstrateCollections() {
  print('\n--- Collections ---');

  List<int> numbers = [1, 2, 3, 4];
  Set<String> fruits = {'apple', 'banana', 'apple'};
  Map<String, int> scores = {'Math': 90, 'Physics': 85};

  print('List: $numbers');
  print('Set (unique): $fruits');
  print('Map: $scores');
}

void demonstrateNullSafety() {
  print('\n--- Null Safety ---');

  String? nullableText;
  nullableText ??= 'Default value';

  late String lateInitialized;
  lateInitialized = 'Initialized later';

  print('Nullable text: $nullableText');
  print('Late variable: $lateInitialized');
}
