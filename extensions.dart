void main(List<String> args) {
  print('---------- four times int');
  int value = 20;
  print(value.fourTimes);
  print('---------- reversed String');
  String hello = 'hello world'; //dlrow olleh
  print(hello.reverse);
  print(hello.split(' ').first);
  print('---------- sum of iterables');
  print([2, 4, 5, 3].sum);
  print([5.0, 6.2, 5].sum);
  print('---------- costum Ranges in dart');
  print(1.to(10));
  print(10.to(1, inclusive: false));
  print(1.to(10));
  print(10.to(10));
}

// this is global so it is seen to all classes
extension on int {
  int get fourTimes => this * 4;
}

// reversing of string
extension on String {
  String get reverse => split('').reversed.join();
}

// generics mixed with extensions to find precise dataType
extension iterableOfValues<T extends num> on Iterable<T> {
  T get sum => reduce((a, b) => a + b as T);
}

// costum Ranges in Dart
extension on int {
  Iterable<int> to(int end, {bool inclusive = true}) =>
      end > this
          ? [for (var i = this; i < end; i++) i, if (inclusive) end]
          : [for (var i = this; i > end; i--) i, if (inclusive) end];
}
