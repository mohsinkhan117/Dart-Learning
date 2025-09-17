// void main(List<String> args) {
//   final woof = Animal(name: 'dog', type: AnimalType.dog);
//   final witaker = Animal(name: 'witaker', type: AnimalType.cat);
// }

// enum AnimalType { dog, cat, rabbit }

// class Animal {
//   Animal({required this.name, required this.type});
//   String name;
//   var type;
// }

void main(List<String> args) {
  final doubelValue = eitherIntOrDouble(WhatToRetrun.double) as double;//type cas
  print(doubelValue);
}

enum WhatToRetrun { int, double }

num eitherIntOrDouble(WhatToRetrun whatToReturn) {
  switch (whatToReturn) {
    case WhatToRetrun.int:
      return 1;
    case WhatToRetrun.double:
      return 1.0;
  }
}
