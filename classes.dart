// void main() {
//   final person1 = Person(name: 'aliyamin', age: '30');
//   person1.name = 'ali';
//   person1.age = '20';
//   print(person1.name);
//   print(person1.age);
//   final mohsin = Person.mohsin();
//   print(mohsin.name);
//   print(mohsin.age);
//   final personAge = Person.personAge('40');
//   print(personAge.name);
//   print(personAge.age);
// }

// class Person {
//   Person({required this.name, required this.age});
//   String name;
//   String age;
//   //  get age=>_age;
//   Person.mohsin() : name = 'Mohsin', age = '20'; // this is hard coded

//   Person.personAge(this.age)
//     : name =
//           'AnyPersonName'; // this requires only the age( positional parameter)

//   Person.opetional({
//     String? name,
//     String? age,
//   }) // this will take the default values if not passed in call
//   : name = name ?? 'Mohisn Khan',
//        age = age ?? '23';
// }

//==================== Inheritance =======================

// void main() {
//   final motor = Vehicle(4);
//   print(motor);
//   print(motor.toTerminal());
//   print(car().toTerminal());
//   print(motorcycle().toTerminal());
// }

// class Vehicle {
//   final int wheelCount;
//   const Vehicle(this.wheelCount);
//   // @override
//   String toTerminal() {
//     return '$runtimeType has $wheelCount';
//   }
// }

// class car extends Vehicle {
//   car() : super(4);
// }

// class motorcycle extends Vehicle {
//   motorcycle() : super(2);
// }

//=======================================================
// void main(List<String> args) {
//   const ali = Person('Ali', 'khalid');
//   print(ali.fullName);
// }

// class Person {
//   final String firstName;
//   final String lastName;

//   // final String fullName;
//   // const Person(this.firstName, this.lastName)
//   //   : fullName = firstName + lastName; // or fullname= '$firstName $lastName';
//   String get fullName =>
//       '$firstName $lastName'; // this is doing the same job of initializer list as above
//   const Person(this.firstName, this.lastName);
// }

//================ Methods =================
// void main(List<String> args) {
//   final car = Car();
//   car.accelarating(speed: 50);
//   car.stop();
// }

// /* method are functions and this does not require constructor of the class,
// they just make copy of the class by changing its parameters */
// class Car {
//   int speed = 0;
//   // Car(this.speed);
// void accelarating({required int speed}) {
//   this.speed = speed;
//   print('car is Accelarating at $speed');
//   // return ' car is Accelarating at $speed';}
// }

// void stop() {
//   int speed = 0;
//   print('stopping... ');
//   print('stoped, speed is $speed ');
// }
// }

// ============= Getters and Setters =================

// void main(List<String> args) {
//   final car = Car();
//   try {
//     car.accelarating(speed: 40);
//     car.accelarating(speed: -1);
//   } catch (e) {
//     print(e);
//   }
// }

// class Car {
//   int _speed = 0;
//   int get speed => _speed;
//   set speed(int newSpeed) {
//     if (speed > 0) {
//       print('Accelaratind at $speed');
//     } else {
//       throw Exception('Speed cannot be nagative');
//     }
//   }

//   void accelarating({required int speed}) {
//     this.speed = speed;
//     print('car is Accelarating at $speed');
//     // return ' car is Accelarating at $speed';}
//   }

//   void stop() {
//     int speed = 0;
//     print('stopping... ');
//     print('stoped, speed is $speed ');
//   }
// }
// // ================== Static Methods =======================
// void main(List<String> args) {
//   Person
//       .name = // object of the class is not created??? bcs of static property, this is called static access
//       'Mohsin'; // if static methods gives us access to the class then why we need constructors
//   Person.name = ' Khan';

//   //--------------------
//   // final mohsin =
//   //     Person(); // then it can also be accessed through creating an object/instance
//   // // but it will create copy of the original class
//   // mohsin.name = 'Mohsin';
//   //-------------
//   // print(
//   //   Car._carIntanciated
//   // ); // how is it possible, it is accessed here and working
//   // print(Car._carIntanciated);
//   // print(Car._carIntanciated);   these have access but it is not changing the value of the variable from zero
//   // print(Car._carIntanciated);   why is its scope not limited to only the class
//   // print(Car._carIntanciated);
//   // but when its constructor is made, the private methods are no more accessible
//   Car();
//   print(Car.carInstanciated);
//   Car();
//   print(Car.carInstanciated);
//   Car();
//   print(Car.carInstanciated);

//   /// the static makes it able to hold/change the original value every time it is called like in c++
// }

// class Person {
//   // static does not create copy of the original class but it changes the properties of the class
//   // Person._();
//   static String name = '';
// }

// class Car {
//   static int _carIntanciated = 0;// the outside world can only read this value and cannot change its original value
//   static int get carInstanciated => _carIntanciated; // changes will be made to this getter and not to the original
//   static void _incrementCarInstanciated() => _carIntanciated++;
//   // String name;
//   Car() {
//     // constructor body will automatically the fuction when it is used in main fn.
//     _incrementCarInstanciated();
//   }
// }

// ============== Factory Constructors ===================
void main(List<String> args) {
  print(vehicle.car());
  print(vehicle.truck());
}

class vehicle {
  const vehicle();

  /// factory constructor make us able to access the instances of the subclasses and make instances of them
  factory vehicle.car() => Car();
  factory vehicle.truck() => Truck();
  @override // why need override here as it also works without override
  String toString() {
    return 'vehicle of type is $runtimeType';
  }
}

class Car extends vehicle {
  const Car();
}

class Truck extends vehicle {
  const Truck();
}
