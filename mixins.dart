// void main(List<String> args) {
//   final ali = Person();
//   ali.jump(40);
//   ali.walk(30);
//   final doggy = Dog();
//   doggy.jump(40);

// }

// // mixins are used to be accessible that feature to more than one classes
// // inheritance will not allow classes to share properties of the subclass to the super class
// // these are three mixins and i want there properties to be used by a class

// ///
// mixin HasSpeed {
//   abstract int speed;
// }
// mixin CanWalk on HasSpeed {
//   void walk(speed) {
//     print('$runtimeType can walk with the speed of $speed');
//     this.speed = speed;
//   }
// }
// mixin CanJump on HasSpeed {
//   void jump(speed) {
//     print('$runtimeType can jump with the speed of $speed');
//     this.speed = speed;
//   }
// }

// // classes which will use these mixins properties
// class Person with HasSpeed, CanJump, CanWalk {
//   @override
//   int speed = 0;
//   Person();
// }

// class Dog with HasSpeed, CanJump {
//   @override
//   int speed = 0;
//   Dog();
// }
//=========Mixin as parameter of function==========
/// mixins are dataTypes themeselves
void main(List<String> args) {
  final ali = Person(firstName: 'Ali', lastName: 'Khalid');
  print(ali.fullName); // both will do the same thing
  print(getFullName(ali)); // this is just calling the mixin explicitly
}

mixin HasFirstName {
  String get firstName;
}

mixin HasLastName {
  String get lastName;
}
// this mixin will get the firstName and the LastName
mixin HasFullName on HasFirstName, HasLastName {
  String get fullName => '$firstName $lastName';
}
// function to use the fullName mixin
String getFullName(HasFullName name) {
  return name.fullName;
}

// class
class Person with HasFirstName, HasLastName, HasFullName {
  @override
  final String firstName;

  @override
  final String lastName;
  Person({required this.firstName, required this.lastName});
}
