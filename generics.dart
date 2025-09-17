// void main(List<String> args) {
//   final int intValue = eitherIntOrDouble();
//   final double doubleValue = eitherIntOrDouble();
//   print(intValue);
//   print(doubleValue);
//   print(eitherIntOrDouble()); //exception here
// }

// T eitherIntOrDouble<T extends num>() {
//   switch (T) {
//     case int:
//       return 1 as T;

//     case double:
//       return 1.0 as T;
//     default:
//       throw Exception('Something else');
//   }
// }

//==============================================
void main(List<String> args) {
  print(objectDataType(1, 'string')); // false
  print(objectDataType(1, 4)); // true
  print(objectDataType('anything', 'string')); // true
  print(objectDataType(2.01, 1)); //false
  print('------------------');
  print(genericsDataType(1, 2));
  print(genericsDataType('string', true));
  print(genericsDataType(4, 4.0));
}

bool objectDataType(Object a, Object b) {
  return a.runtimeType == b.runtimeType;
}

// this same program can be done with generics but with less code
bool genericsDataType<Left, Right>(Left a, Right b) {
  return (Left == Right);
}
