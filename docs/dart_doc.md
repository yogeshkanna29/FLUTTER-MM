# Languages

# Introduction

## Hello World

```dart
void main() {
  print('Hello, World!');
}
```

## Variables

```dart
var name = 'Voyager I';
var year = 1977;
var antennaDiameter = 3.7;
var flybyObjects = ['Jupiter', 'Saturn', 'Uranus', 'Neptune'];
var image = {
  'tags': ['saturn'],
  'url': '//path/to/saturn.jpg',
};
```

## Control flow statements

```dart
if (year >= 2001) {
  print('21st century');
} else if (year >= 1901) {
  print('20th century');
}

for (final object in flybyObjects) {
  print(object);
}

for (int month = 1; month <= 12; month++) {
  print(month);
}

while (year < 2016) {
  year += 1;
}
```

## Functions

```dart
int fibonacci(int n) {
  if (n == 0 || n == 1) return n;
  return fibonacci(n - 1) + fibonacci(n - 2);
}

var result = fibonacci(20);
```

> A shorthand => (arrow) syntax

```dart
flybyObjects.where((name) => name.contains('turn')).forEach(print);
```

## Comments

> Dart comments usually start with //.

## Imports

```dart
// Importing core libraries
import 'dart:math';

// Importing libraries from external packages
import 'package:test/test.dart';

// Importing files
import 'path/to/my_other_file.dart';
```

## Classes

```dart
class Spacecraft {
  String name;
  DateTime? launchDate;

  // Read-only non-final property
  int? get launchYear => launchDate?.year;

  // Constructor, with syntactic sugar for assignment to members.
  Spacecraft(this.name, this.launchDate) {
    // Initialization code goes here.
  }

  // Named constructor that forwards to the default one.
  Spacecraft.unlaunched(String name) : this(name, null);

  // Method.
  void describe() {
    print('Spacecraft: $name');
    // Type promotion doesn't work on getters.
    var launchDate = this.launchDate;
    if (launchDate != null) {
      int years = DateTime.now().difference(launchDate).inDays ~/ 365;
      print('Launched: $launchYear ($years years ago)');
    } else {
      print('Unlaunched');
    }
  }
}
```

> You might use the Spacecraft class like this:

```dart
var voyager = Spacecraft('Voyager I', DateTime(1977, 9, 5));
voyager.describe();

var voyager3 = Spacecraft.unlaunched('Voyager III');
voyager3.describe();
```

## Enums

```dart
enum PlanetType { terrestrial, gas, ice }
```

```dart
/// Enum that enumerates the different planets in our solar system
/// and some of their properties.
enum Planet {
  mercury(planetType: PlanetType.terrestrial, moons: 0, hasRings: false),
  venus(planetType: PlanetType.terrestrial, moons: 0, hasRings: false),
  earth(planetType: PlanetType.terrestrial, moons: 0, hasRings: false),
  jupiter(planetType: PlanetType.terrestrial, moons: 0, hasRings: false),
  uranus(planetType: PlanetType.ice, moons: 27, hasRings: true),
  neptune(planetType: PlanetType.ice, moons: 14, hasRings: true);

  /// A constant generating constructor
  const Planet({
    required this.planetType,
    required this.moons,
    required this.hasRings,
  });

  /// All instance variables are final
  final PlanetType planetType;
  final int moons;
  final bool hasRings;

  /// Enhanced enums support getters and other methods
  bool get isGiant =>
      planetType == PlanetType.gas || planetType == PlanetType.ice;
}
```

> You might use the Planet enum like this:

```dart
final yourPlanet = Planet.earth;

if (!yourPlanet.isGiant) {
  print('Your planet is not a "giant planet".');
}
```

```dart
// Instead of the full, explicit syntax:
Planet myPlanet = Planet.venus;

// You can use a dot shorthand:
Planet myPlanet = .venus;
```

## Inheritance

> Dart has single inheritance.

```dart
class Orbiter extends Spacecraft {
  double altitude;
  Orbiter(super.name, DateTime super.launchDate, this.altitude);
}
```

## Mixins

> Mixins are a way of reusing code in multiple class hierarchies.

```dart
mixin Piloted {
  int astronauts = 1;

  void describeCrew() {
    print('Number of astronauts: $astronauts');
  }
}
```

> To add a mixin's capabilities to a class, just extend the class with the mixin.

```dart
class PilotedCraft extends Spacecraft with Piloted {
  // ···
}
```

## Interfaces and abstract classes

```dart
class MockSpaceship implements Spacecraft {
  // ···
}
```

```dart
abstract class Describable {
  void describe();

  void describeWithEmphasis() {
    print('=========');
    describe();
    print('=========');
  }
}
```

## Async

> Avoid callback hell and make your code much more readable by using async and await.

```dart
const oneSecond = Duration(seconds: 1);
// ···
Future<void> printWithDelay(String message) async {
  await Future.delayed(oneSecond);
  print(message);
}
```

> The method above is equivalent to:

```dart
Future<void> printWithDelay(String message) {
  return Future.delayed(oneSecond).then((_) {
    print(message);
  });
}
```

> As the next example shows, async and await help make asynchronous code easy to read.

```dart
Future<void> createDescriptions(Iterable<String> objects) async {
  for (final object in objects) {
    try {
      var file = File('$object.txt');
      if (await file.exists()) {
        var modified = await file.lastModified();
        print(
          'File for $object already exists. It was modified on $modified.',
        );
        continue;
      }
      await file.create();
      await file.writeAsString('Start describing $object in this file.');
    } on IOException catch (e) {
      print('Cannot create description for $object: $e');
    }
  }
}
```

> You can also use async\*, which gives you a nice, readable way to build streams.

```dart
Stream<String> report(Spacecraft craft, Iterable<String> objects) async* {
  for (final object in objects) {
    await Future.delayed(oneSecond);
    yield '${craft.name} flies by $object';
  }
}
```

## Exceptions

> To raise an exception, use throw:

```dart
if (astronauts == 0) {
  throw StateError('No astronauts.');
}
```

> To catch an exception, use a try statement with on or catch (or both)

```dart
Future<void> describeFlybyObjects(List<String> flybyObjects) async {
  try {
    for (final object in flybyObjects) {
      var description = await File('$object.txt').readAsString();
      print(description);
    }
  } on IOException catch (e) {
    print('Could not describe object: $e');
  } finally {
    flybyObjects.clear();
  }
}
```

## Important concepts

- Sound null safety
- var number = 101 number is inferred to be of type int.
- int x = nullableButNotNullInt!
- Object?
- List<int> | List<Object>
- main()
- Dart doesn't have the keywords public, protected, and private. If an identifier starts with an underscore (\_), it's private to its library.
- condition ? expr1 : expr2
- Dart tools can report two kinds of problems: warnings and errors.

---

# Variables

```dart
var name = 'Bob';
Object name = 'Bob';
String name = 'Bob';
```

## Null safety

> The Dart language enforces sound null safety.

```dart
String? name  // Nullable type. Can be `null` or string.

String name   // Non-nullable type. Cannot be `null` but can be string.
```

## Default value

> Uninitialized variables that have a nullable type have an initial value of null. Even variables with numeric types are initially null, because numbers—like everything else in Dart—are objects.

```dart
int? lineCount;
assert(lineCount == null);
```

> With null safety, you must initialize the values of non-nullable variables before you use them:

```dart
int lineCount = 0;
```

```dart
int lineCount;

if (weLikeToCount) {
  lineCount = countLines();
} else {
  lineCount = 0;
}

print(lineCount);
```

## Late variables

```dart
late String description;

void main() {
  description = 'Feijoada!';
  print(description);
}
```

```dart
// This is the program's only call to readThermometer().
late String temperature = readThermometer(); // Lazily initialized.
```

## Final and const

> Instance variables can be final but not const.

```dart
final name = 'Bob'; // Without a type annotation
final String nickname = 'Bobby';
```

> We can't change the value of a final variable:

```dart
static analysis: failure
name = 'Alice'; // Error: a final variable can only be set once.
```

```dart
const bar = 1000000; // Unit of pressure (dynes/cm2)
const double atm = 1.01325 * bar; // Standard atmosphere

var foo = const [];
final bar = const [];
const baz = []; // Equivalent to `const []`
```

> You can define constants that use type checks and casts (is and as), collection if, and spread operators (... and ...?):

```dart
const Object i = 3; // Where i is a const Object with an int value...
const list = [i as int]; // Use a typecast.
const map = {if (i is int) i: 'int'}; // Use is and collection if.
const set = {if (list is List<int>) ...list}; // ...and a spread.
```

## Wildcard variables

- Local variable declaration.

```dart
main() {
  var _ = 1;
  int _ = 2;
}
```

- For loop variable declaration.

```dart
for (var _ in list) {}
```

- Catch clause parameters.

```dart
try {
  throw '!';
} catch (_) {
  print('oops');
}
```

- Generic type and function type parameters.

```dart
class T<_> {}
void genericFunction<_>() {}

takeGenericCallback(<_>() => true);
```

- Function parameters.

```dart
Foo(_, this._, super._, void _()) {}

list.where((_) => true);

void f(void g(int _, bool _)) {}

typedef T = void Function(String _, String _);
```

- Function parameters.

```dart
Foo(_, this._, super._, void _()) {}

list.where((_) => true);

void f(void g(int _, bool _)) {}

typedef T = void Function(String _, String _);
```

> Tips : Enable the lint unnecessary*underscores to identify where a single non-binding wildcard variable * can replace the previous convention of using multiple binding underscores (**,\_**, etc.) to avoid name collisions.

---

# Operators

| Description              | Operator                                        | Associativity |
| ------------------------ | ----------------------------------------------- | ------------- | --- | ---- |
| unary postfix            | expr ++ expr -- () [] ?[] . ?. !                | None          |
| unary prefix             | - expr ! expr ~ expr ++ expr -- expr await expr | None          |
| multiplicative           | \* / % ~/                                       | Left          |
| additive                 | + -                                             | Left          |
| shift                    | << >> >>>                                       | Left          |
| bitwise AND              | &                                               | Left          |
| bitwise XOR              | ^                                               | Left          |
| bitwise OR               | \|                                              | Left          |
| relational and type test | >= > <= < as is is!                             | None          |
| equality                 | == !=                                           | None          |
| logical AND              | &&                                              | Left          |
| logical OR               | \\                                              | \\            |     | Left |
| if-null                  | ??                                              | Left          |
| conditional              | expr1 ? expr2 : expr3                           | Right         |
| cascade                  | .. ?..                                          | Left          |
| assignment               | = \*= /= += -= &= ^= etc.                       | Right         |
| spread                   | ... ...?                                        | None          |

```dart
a++
a + b
a = b
a == b
c ? a : b
a is T
```

## Operator precedence example

```dart
// Parentheses improve readability.
if ((n % i == 0) && (d % i == 0)) {
  // ...
}

// Harder to read, but equivalent.
if (n % i == 0 && d % i == 0) {
  // ...
}
```

## Arithmetic operators

| Operator | Meaning                                                                  |
| -------- | ------------------------------------------------------------------------ |
| +        | Add                                                                      |
| -        | Subtract                                                                 |
| -expr    | Unary minus, also known as negation (reverse the sign of the expression) |
| \*       | Multiply                                                                 |
| /        | Divide                                                                   |
| ~/       | Divide, returning an integer result                                      |
| %        | Get the remainder of an integer division (modulo)                        |

```dart
assert(2 + 3 == 5);
assert(2 - 3 == -1);
assert(2 * 3 == 6);
assert(5 / 2 == 2.5); // Result is a double
assert(5 ~/ 2 == 2); // Result is an int
assert(5 % 2 == 1); // Remainder

assert('5/2 = ${5 ~/ 2} r ${5 % 2}' == '5/2 = 2 r 1');
```

> Dart also supports both prefix and postfix increment and decrement operators.

| Operator | Meaning                                      |
| -------- | -------------------------------------------- |
| ++var    | var = var + 1 (expression value is var + 1 ) |
| var++    | var = var + 1 (expression value is var )     |
| --var    | var = var - 1 (expression value is var - 1 ) |
| var--    | var = var - 1 (expression value is var )     |

> Example:

```dart
int a;
int b;

a = 0;
b = ++a; // Increment a before b gets its value.
assert(a == b); // 1 == 1

a = 0;
b = a++; // Increment a after b gets its value.
assert(a != b); // 1 != 0

a = 0;
b = --a; // Decrement a before b gets its value.
assert(a == b); // -1 == -1

a = 0;
b = a--; // Decrement a after b gets its value.
assert(a != b); // -1 != 0
```

## Equality and relational operators

| Operator | Meaning                     |
| -------- | --------------------------- |
| ==       | Equal; see discussion below |
| !=       | Not equal                   |
| >        | Greater than                |
| <        | Less than                   |
| >=       | Greater than or equal to    |
| <=       | Less than or equal to       |

```dart
assert(2 == 2);
assert(2 != 3);
assert(3 > 2);
assert(2 < 3);
assert(3 >= 3);
assert(2 <= 3);
```

## Type test operators

| Operator | Meaning                                            |
| -------- | -------------------------------------------------- |
| as       | Typecast (also used to specify library prefixes )  |
| is       | True if the object has the specified type          |
| is!      | True if the object doesn't have the specified type |

```dart
(employee as Person).firstName = 'Bob';
```

```dart
if (employee is Person) {
  // Type check
  employee.firstName = 'Bob';
}
```

## Assignment operators

```dart
// Assign value to a
a = value;
// Assign value to b if b is null; otherwise, b stays the same
b ??= value;
```

| \*               |
| ---------------- |
| = \*= %= >>>= ^= |
| += /= <<= &= =   |
| -= ~/= >>=       |

For an operator op: a op= b a = a op b
Example: a += b a = a + b

```dart
var a = 2; // Assign using =
a *= 3; // Assign and multiply: a = a * 3
assert(a == 6);
```

## Logical operators

| Operator | Meaning                                                                  |
| -------- | ------------------------------------------------------------------------ | --- | ---------- |
| !expr    | inverts the following expression (changes false to true, and vice versa) |
| \\       | \\                                                                       |     | logical OR |
| &&       | logical AND                                                              |

```dart
if (!done && (col == 0 || col == 3)) {
  // ...Do something...
}
```

## Bitwise and shift operators

| Operator | Meaning                                               |
| -------- | ----------------------------------------------------- | --- |
| &        | AND                                                   |
|          |                                                       | OR  |
| ^        | XOR                                                   |
| ~expr    | Unary bitwise complement (0s become 1s; 1s become 0s) |
| <<       | Shift left                                            |
| >>       | Shift right                                           |
| >>>      | Unsigned shift right                                  |

```dart
final value = 0x22;
final bitmask = 0x0f;

assert((value & bitmask) == 0x02); // AND
assert((value & ~bitmask) == 0x20); // AND NOT
assert((value | bitmask) == 0x2f); // OR
assert((value ^ bitmask) == 0x2d); // XOR

assert((value << 4) == 0x220); // Shift left
assert((value >> 4) == 0x02); // Shift right

// Shift right example that results in different behavior on web
// because the operand value changes when masked to 32 bits:
assert((-value >> 4) == -0x03);

assert((value >>> 4) == 0x02); // Unsigned shift right
assert((-value >>> 4) > 0); // Unsigned shift right
```

## Conditional expressions

```dart
var visibility = isPublic ? 'public' : 'private';

String playerName(String? name) => name ?? 'Guest';
```

```dart
// Slightly longer version uses ?: operator.
String playerName(String? name) => name != null ? name : 'Guest';

// Very long version uses if-else statement.
String playerName(String? name) {
  if (name != null) {
    return name;
  } else {
    return 'Guest';
  }
}
```

## Cascade notation

```dart
var paint = Paint()
  ..color = Colors.black
  ..strokeCap = StrokeCap.round
  ..strokeWidth = 5.0;
```

> The previous example is equivalent to this code:

```dart
var paint = Paint();
paint.color = Colors.black;
paint.strokeCap = StrokeCap.round;
paint.strokeWidth = 5.0;
```

```dart
document.querySelector('#confirm') // Get an object.
  ?..textContent =
      'Confirm' // Use its members.
  ..classList.add('important')
  ..onClick.listen((e) => window.alert('Confirmed!'))
  ..scrollIntoView();
```

> The previous code is equivalent to the following:

```dart
final button = document.querySelector('#confirm');
button?.textContent = 'Confirm';
button?.classList.add('important');
button?.onClick.listen((e) => window.alert('Confirmed!'));
button?.scrollIntoView();
```

> You can also nest cascades. For example:

```dart
final addressBook =
    (AddressBookBuilder()
          ..name = 'jenny'
          ..email = 'jenny@example.com'
          ..phone =
              (PhoneNumberBuilder()
                    ..number = '415-555-0100'
                    ..label = 'home')
                  .build())
        .build();
```

## Spread operators

> The spread operator isn't actually an operator expression. The .../...?

```dart
[...a + b]
```

## Other operators

| Operator | Name                         | Meaning                                                                                                                                                                                                                                            |
| -------- | ---------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---- |
| ()       | Function application         | Represents a function                                                                                                                                                                                                                              | call |
| []       | Subscript access             | Represents a call to the overridable [] operator; example: fooList[1] passes the int 1 to fooList to access the element at index 1                                                                                                                 |
| ?[]      | Conditional subscript access | Like [] , but the leftmost operand can be null; example: fooList?[1] passes the int 1 to fooList to access the element at index 1 unless fooList is null (in which case the expression evaluates to null)                                          |
| .        | Member access                | Refers to a property of an expression; example: foo.bar selects property bar from expression foo                                                                                                                                                   |
| ?.       | Conditional member access    | Like . , but the leftmost operand can be null; example: foo?.bar selects property bar from expression foo unless foo is null (in which case the value of foo?.bar is null)                                                                         |
| !        | Not-null assertion operator  | Casts an expression to its underlying non-nullable type, throwing a runtime exception if the cast fails; example: foo!.bar asserts foo is non-null and selects the property bar , unless foo is null (in which case a runtime exception is thrown) |

---

# Comments

## Single-line comments

```dart
void main() {
  // TODO: refactor into an AbstractLlamaGreetingFactory?
  print('Welcome to my Llama farm!');
}
```

## Multi-line comments

```dart
void main() {
  /*
   * This is a lot of work. Consider raising chickens.

  Llama larry = Llama();
  larry.feed();
  larry.exercise();
  larry.clean();
   */
}
```

## Documentation comments

```dart
/// A domesticated South American camelid (Lama glama).
///
/// Andean cultures have used llamas as meat and pack
/// animals since pre-Hispanic times.
///
/// Just like any other animal, llamas need to eat,
/// so don't forget to [feed] them some [Food].
class Llama {
  String? name;

  /// Feeds your llama [food].
  ///
  /// The typical llama eats one bale of hay per week.
  void feed(Food food) {
    // ...
  }

  /// Exercises your llama with an [activity] for
  /// [timeLimit] minutes.
  void exercise(Activity activity, int timeLimit) {
    // ...
  }
}
```

# Types

# Built-in types

- Numbers (int, double)
- Strings (String)
- Booleans (bool)
- Records ((value1, value2))
- Functions (Function)
- Lists (List, also known as arrays)
- Sets (Set)
- Maps (Map)
- Runes (Runes; often replaced by the characters API)
- Symbols (Symbol)
- The value null (Null)

## Numbers

```dart
var x = 1;
var hex = 0xDEADBEEF;

var y = 1.1;
var exponents = 1.42e5;

num x = 1; // x can have both int and double values
x += 2.5;

double z = 1; // Equivalent to double z = 1.0.
```

> Here's how you turn a string into a number, or vice versa:

```dart
// String -> int
var one = int.parse('1');
assert(one == 1);

// String -> double
var onePointOne = double.parse('1.1');
assert(onePointOne == 1.1);

// int -> String
String oneAsString = 1.toString();
assert(oneAsString == '1');

// double -> String
String piAsString = 3.14159.toStringAsFixed(2);
assert(piAsString == '3.14');
```

```dart
assert((3 << 1) == 6); // 0011 << 1 == 0110
assert((3 | 4) == 7); // 0011 | 0100 == 0111
assert((3 & 4) == 0); // 0011 & 0100 == 0000
```

```dart
const msPerSecond = 1000;
const secondsUntilRetry = 5;
const msUntilRetry = secondsUntilRetry * msPerSecond;
```

```dart
var n1 = 1_000_000;
var n2 = 0.000_000_000_01;
var n3 = 0x00_14_22_01_23_45; // MAC address
var n4 = 555_123_4567; // US Phone number
var n5 = 100__000_000__000_000; // one hundred million million!
```

## Strings

```dart
var s1 = 'Single quotes work well for string literals.';
var s2 = "Double quotes work just as well.";
var s3 = 'It\'s easy to escape the string delimiter.';
var s4 = "It's even easier to use the other delimiter.";
```

```dart
var s = 'string interpolation';

assert(
  'Dart has $s, which is very handy.' ==
      'Dart has string interpolation, '
          'which is very handy.',
);
assert(
  'That deserves all caps. '
          '${s.toUpperCase()} is very handy!' ==
      'That deserves all caps. '
          'STRING INTERPOLATION is very handy!',
);
```

```dart
var s1 =
    'String '
    'concatenation'
    " works even over line breaks.";
assert(
  s1 ==
      'String concatenation works even over '
          'line breaks.',
);

var s2 = 'The + operator ' + 'works, as well.';
assert(s2 == 'The + operator works, as well.');
```

```dart
var s = r'In a raw string, not even \n gets special treatment.';
```

```dart
// These work in a const string.
const aConstNum = 0;
const aConstBool = true;
const aConstString = 'a constant string';

// These do NOT work in a const string.
var aNum = 0;
var aBool = true;
var aString = 'a string';
const aConstList = [1, 2, 3];

const validConstString = '$aConstNum $aConstBool $aConstString';
// const invalidConstString = '$aNum $aBool $aString $aConstList';
```

## Booleans

```dart
// Check for an empty string.
var fullName = '';
assert(fullName.isEmpty);

// Check for zero.
var hitPoints = 0;
assert(hitPoints == 0);

// Check for null.
var unicorn = null;
assert(unicorn == null);

// Check for NaN.
var iMeantToDoThis = 0 / 0;
assert(iMeantToDoThis.isNaN);
```

## Runes and grapheme clusters

> In Dart, runes expose the Unicode code points of a string. You can use the characters package to view or manipulate user-perceived characters, also known as Unicode (extended) grapheme clusters.

```dart
import 'package:characters/characters.dart';

void main() {
  var hi = 'Hi 🇩🇰';
  print(hi);
  print('The end of the string: ${hi.substring(hi.length - 1)}');
  print('The last character: ${hi.characters.last}');
}
```

## Symbols

```dart
#radix
#bar
```

---

# Records

## Record syntax

```dart
var record = ('first', a: 2, b: true, 'last');
```

```dart
(int, int) swap((int, int) record) {
  var (a, b) = record;
  return (b, a);
}
```

```dart
// Record type annotation in a variable declaration:
(String, int) record;

// Initialize it with a record expression:
record = ('A string', 123);
```

```dart
// Record type annotation in a variable declaration:
({int a, bool b}) record;

// Initialize it with a record expression:
record = (a: 123, b: true);
```

> record's type definition

```dart
({int a, int b}) recordAB = (a: 1, b: 2);
({int x, int y}) recordXY = (x: 3, y: 4);

// Compile error! These records don't have the same type.
// recordAB = recordXY;
```

```dart
(int a, int b) recordAB = (1, 2);
(int x, int y) recordXY = (3, 4);

recordAB = recordXY; // OK.
```

## Record fields

```dart
var record = ('first', a: 2, b: true, 'last');

print(record.$1); // Prints 'first'
print(record.a); // Prints 2
print(record.b); // Prints true
print(record.$2); // Prints 'last'
```


