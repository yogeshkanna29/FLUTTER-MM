// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'dart:async';

void main() {
  //   Object Oriented Programming (OOP)
  //   1. Polymorphism

  // Call from parent class

  //     Animal cat = Cat();
  //     cat.sound();
  //     cat = Dog();
  //     cat.sound();

  //     Cat car = Cat();
  //     car.sound();
  //     Dog dog = Dog();
  //     dog.sound();

  //   2. Abstraction

  //   Animal anim = Cat();
  //   anim.sound();
  //   Animal anim2 = Dog();
  //   anim2.sound();

  //   3. Inheritance
  //   4. Encapsulation

  // Printing strings

  //     String value = 'Hello';
  //     for(int i = 0; i < value.length; i++){
  //       print(value[i]);
  //     }

  //     String name = 'Yogesh';
  //     printName(12, name: name, greeting: 'Welcome to Dart');

  //     final stuff = printStuff();

  //   print(stuff.name);
  //   print(stuff.age);

  //   IIFE

  //   () {
  //     print('Yo Yo');
  //   }();

  // Object work with Class and methods

  //   final cookie = Cookie(shape: 'Circle', size: 16.3);
  //   print(cookie.shape);
  //   print(cookie.size);
  //   print(cookie.height);
  //   cookie.setHeight = 15;
  //   print(cookie.height);

  //   //   Cookie cookie = Cookie();
  //   print('${cookie.size} cm');
  //   cookie.baking();
  //   final isCookieCooling = cookie.isCooling();
  //   print(isCookieCooling);

  // Constants

  //   final constants = Constants();
  //   print(Constants.greeting);

  // Accesing the Vehicle classes

  //     final car = Car();
  //     print(car.accelerate());
  //     print(car.speed);
  //     print(car.isEngineWorking);
  //     print((car as Car).noOfWheels);

  //     Truck truck = Truck();
  //     print(truck.isEngineWorking);
  //     print(truck.noOfWheels);

  //   Car feature

  final car = Car();
  car.accelarate();
  print(car.speed);

  //   Truck feature

  final truck = Truck();
  print(truck.noOfWheels);

  //   Sealed, final, base, interface, mixin

  // Mixin example
//     final anim = Animal();
//     anim.fn();

//   Sealed implementation
//     Animal animal = Human();

//     switch(animal){
//       case Dog():
//         print('Dog');
//       case Cat():
//         print('Cat');
//       case Human():
//         print('Human');
//     }

  //   List
  //   10, 20, 30

  //   List<int> marks = [10, 20, 30];
  //   print(marks);

  //   With T class Generics

  //   final student = Student<String>('20');
  //   print(student.name);

  //   List students = [
  //     Student('Yogesh'),
  //     Student('Bala'),
  //     Student('Karthick'),
  //     'Hellow',
  //     4,
  //     false,
  //   ];

  //   final student = students[2];

  //   if (student is Student) {
  //     print(student.name);
  //   } else {
  //     print(student);
  //   }

  //   final studentYogesh = Student('Yogesh', 10);

  //   List<Student> students = [
  //     studentYogesh,
  //     Student('Bala', 20),
  //     Student('Karthick', 30),
  //     Student('Aakanksha', 40),
  //   ];

  // replace
  //   students[2] = Student('Kanna');

  //   students.add(Student('New Kid'));
  //   students.insert(0, Student('Old kid'));
  //   students.remove(studentYogesh);

  //   List<Student> filteredStudents = [];

  //   for (int i = 0; i < students.length; i++) {
  //     if (students[i].mark >= 20) {
  //       filteredStudents.add(students[i]);
  //     }
  //   }

  // To filter the values based on the conditions
  //   final filteredStudents = students
  //       .where((student) => student.mark >= 20)
  //       .toList();

  //   //  reversed, start,
  //   //   print(filteredStudents.toSet());
  //   print(filteredStudents);

  // Map with String nd int

  //   Map<String, int> marks = {
  //     'Virat': 90,
  //     'Rohit': 85,
  //     'Rahul': 95,
  //   };

  // Map with int nd String

  //   Map<int, String> marks = {
  //     10: '10',
  //     20: '20',
  //     30: '30',
  //   };

  //   marks[40] = '40';
  //   marks[10] = '100';

  //   final anotherMap = {
  //     40: '40',
  //     50: '50',
  //     60: 'Hello'
  //   };

  //   marks.addAll(anotherMap);

  //   for(int i = 0; i < marks.length; i++){
  //     print('${marks.keys.toList()[i]} : ${marks.values.toList()[i]}');
  //   }

  //   print(marks);

  // simpler way
  //   marks.forEach((key, val){
  //     print('$key : $val');
  //   });

  // list of maps

  //   Map<String, int> Rohan = {'History': 90, 'Maths': 80, 'CS': 92};

  //   List<Map<String, int>> marks = [
  //     {'History': 80, 'Maths': 70, 'CS': 62},
  //     {'History': 70, 'Maths': 60, 'CS': 72},
  //     Rohan,
  //   ];

  //   marks.map((e) {
  //     e.forEach((key, val) {
  //       print('$key : $val');
  //     });
  //   });

  // Enums -> Enumerations
  //   final employee1 = Employee('Siva', EmployeeType.finance);
  //   final employee2 = Employee('Yogesh', EmployeeType.swe);
  //   final employee3 = Employee('Bala', EmployeeType.marketing);

  //   employee1.fn();
  //   employee3.fn();

  // Exception handling

  //   try {
  //     print(10 ~/ 0);
  //   } catch (e) {
  //     print('Some error occured');
  //   } finally {
  //     print('Finally block executed');
  //   }

  //   print('Rivaan');

  // Futures (Promises)

  //   final result = await giveAResultAfter2Sec();
  //   print(result);
  //   giveAResultAfter2Sec().then((val) {
  //     print(val);
  //   });
  //   print('Hey');
  //   print('Hello');

  //   var url = Uri.https('jsonplaceholder.typicode.com', 'users');
  //   http.get(url).then((val){
  //     print(jsonDecode(val.body));
  //   }).catchError((err){
  //     print(err);
  //   });

  // Streams
  //   countDown().listen(
  //     (val) {
  //       print(val);
  //     },
  //     onDone: () {
  //       print('Hey I completed it!!!!');
  //     },
  //   );

  //   countDown();

  // Creating a reocrd

  //   var records = (4.5, greeting: 'Hi', isAdult: true, 2);
  //   records = (2.0, 2 , greeting: 'Hi', isAdult: false);

  //   print(records.$2);

  //   (double, int)? name = (4.5, 2);
  //   print(name);
  //   name = null;
  //   print(name);

  //   ({int x, int y, int z}) point = (x: 1, y: 2, z: 3);
  //   ({int a, int y, int z}) color = (a: 1, y: 2, z: 3);
  //   point = color;

  //   ({int x, int y, int z}) point = (x: 1, y: 2, z: 3);
  //   ({int x, int y, int z}) color = (x: 1, y: 2, z: 4);
  //   point = color;
  //   print(point);

  //   final list = [1, 2, 3, 4, 5, 6, 7, 8, 9];
  //   final [a, _, c, ...d] = list;
  //   print('$a $c $d');

  // Json Construction & Deconstruction

  //   final jsoned = {
  //     "id": 5,
  //     "name": "Chelsey Dietrich",
  //     "username": "Kamren",
  //     "email": "Lucio_Hettinger@annie.ca",
  //   };

  //   if(jsoned case { 'id': int id, 'name': String name }){
  //     print(id);
  //     print(name);
  //   } else{
  //     print('Incorrect JSON');
  //   }

  //   final {"id": id, "name": name, "username": username, 'email': e} = jsoned;

  //   print(id);
  //   print(name);
  //   print(username);
  //   print(e);

  //   final human = Human('Nice Name', 2);
  //   final Human(:name, :age) = human;
  //   print(name);

  //   List<String> listItems = ['HI', 'MAN'];
  //   //   List<String> listItems = ['Hi', 'Man'];

  //   int index = 2;
  //   switch (listItems) {
  //     case ["Hi" || "HI", "MAN" || "Hi"] when index == 2:
  //       print('dude');
  //     default:
  //       print('bruh');
  //   }

  //   int page = 1;
  //   int lastPage = 1;

  //   final text = switch(page) {
  //       0 => 'Click Here',
  //       1 when page == lastPage => 'Click Me',
  //       _ => 'None',
  //   };

  //   print(text);

  String motivation = 'this is a good world';
  // This is a good world

  motivation = motivation.capitaliseAllLetter();

  print(motivation);
}

extension CapitaliseFirstLetter on String {
  String capitaliseFirstLetter() {
    return this[0].toUpperCase() + substring(1);
  }
}

extension CapitaliseAllLetter on String {
  String capitaliseAllLetter() {
    return this.toUpperCase();
  }
}

// Human class

// class Human {
//   final String name;
//   final int age;
//   Human(this.name, this.age);
// }

// Creating a reocrd

// ({double point, String greeting}) giveMeSomeDoubles() {
//   return (point: 4.5, greeting: 'Hey!');
// }

// Streams

// Stream<int> countDown() {
//   for (int i = 10; i > 0; i--) {
//     yield i;
//     await Future.delayed(Duration(seconds: 1));
//   }

//   return Stream.periodic(Duration(seconds: 1), (val){
//     return val;
//   });
// }

// void countDown() {
//   //   for (int i = 10; i > 0; i--) {
//   //     yield i;
//   //     await Future.delayed(Duration(seconds: 1));
//   //   }
//   final controller = StreamController();
//   controller.sink.add(1);
//   controller.sink.add(2);
//   controller.sink.add(3);
//   controller.sink.add(4);
//   controller.sink.add(5);
//   controller.sink.close();
//   controller.stream.listen(
//     (val) {
//       print(val);
//     },
//     onError: (err) {
//       print(err);
//     },
//   );

//   controller.close();
// }

// Future

// Future<String> giveAResultAfter2Sec() {
//   return Future.delayed(Duration(seconds: 2), () async {
//     return 'Hey!!!!!';
//   });

//     return 'Hey!!!';
//   return Future(() {
//     return 'Hey!!!';
//   });
// }

// enum EmployeeType {
//   swe(200000),
//   finance(250000),
//   marketing(150000);

//   final int salary;
//   const EmployeeType(this.salary);
// }

// class Employee {
//   final String name;
//   final EmployeeType type;

//   Employee(this.name, this.type);

//   void fn() {
//     switch (type) {
//       case EmployeeType.swe:
//         print('Software - ${type.salary}');
//       case EmployeeType.finance:
//         print('Finance - ${type.salary}');
//       case EmployeeType.marketing:
//         print('Marketing - ${type.salary}');
//     }
//   }

// }

// class Student {
//   final String name;
//   final int mark;
//   Student(this.name, this.mark);

//   @override
//   String toString() => 'Student $name';
// }

// Class with T

// class Student<T> {
//   final T name;

//   Student(this.name);

//   void setName(T name) {
//     print('New Name $name');
//   }
// }

// Sealed

sealed class Animal{}

class Human implements Animal{}

class Cat implements Animal{}

class Dog implements Animal{}

// Mixin

// mixin Jump {
//   int jumping = 10;
// }

// mixin Scream {
//   bool isScreaming = false;
// }

// class Animal with Jump, Scream {
//   void fn() {
//     print(jumping);
//     print(isScreaming);
//   }
// }

// Abstract, Polymorphism

// abstract class Animal {
//   void sound();
//   //   {
//   //     print('Animal making sound');
//   //   }
// }

// class Cat extends Animal {
//   @override
//   void sound() {
//     print('Cat making sound');
//   }
// }

// class Dog extends Animal {
//   @override
//   void sound() {
//     print('Dog making sound');
//   }
// }

// Printing string literals

void printName(int? age, {required String name, String? greeting}) {
  print('Hello $name - $age - $greeting');
}

({int age, String name}) printStuff() {
  return (age: 12, name: 'Raju');
}

// Class and their methods

class Cookie {
  final String? shape;
  final double? size;
  Cookie({required this.shape, required this.size}) {
    baking();
    calculateSize();
  }

  //   Private variables
  int _height = 4;
  int _width = 5;

  // Getter
  int get height => _height;

  // Setter
  set setHeight(int h) {
    _height = h;
  }

  // Static functions
  // Static variables

  int calculateSize() {
    return _height * _width;
  }

  void baking() {
    print('Baking has started');
  }

  bool isCooling() {
    return false;
  }
}

// Contants & their attributes

class Constants {
  static String greeting = 'Hello, How are you?';
  static String bye = 'Bye!';
}

// Inheritance, extends , implementation

class OtherClass {
  int speed = 10;
  bool isEngineWorking = false;
  bool isLightOn = true;
}

class Vehicle {
  int noOfWheels = 10;
  void accelarate() {
    print('Accelerating the vehicle');
  }
}

class Car extends OtherClass implements Vehicle {
  @override
  int noOfWheels = 4;

  @override
  void accelarate() {
    speed = speed + 10;
    print('is Engine working :: ${isEngineWorking}');
    print('is Light on :: ${isLightOn}');
    print('Number of wheels :: ${noOfWheels}');
  }
}

class Truck extends Vehicle {
  int noOfWheels = 8;

  void printSomthing() {
    print(noOfWheels);
  }
}
