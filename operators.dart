void main() {
  /*
there are four types of operators:
 1. Unary prefix
     those unary operators which performs some action due to operator used before them exp: --3, ++3, !true,
      bitwise (~, flip zero to ones and ones to zeros).
 2. Unary postfix
     those unary operators which performs some action due to operator used after them  exp: 3--, 3++

 */
  // ================= Unary prefix operators =======================
  // const int age = 10; // const int age = 10; if const is applied on it the values cannot be modified and hence it will give an error
  int age = 10;
  int age2 = --age;
  print(age);
  print(age2);
  print(-age); // simple flipping of sign
  const bool IsMyValue = true;
  print(
    !IsMyValue,
  ); /* this is not giving error bcs not(!) returns the opposite values,
   not modifies the values. here isMyValue is not changed to false just returned to false.*/
  print(~1); // 00000000000000000001 => 111111111111111110; 32bits are flipped

  // ================= Unary postfix operators =======================
  int age3 = 40;
  print(age3--);
  print(age3); // the changed value is printed now

  // bitwise AND operator
  print(age3 & 20); // 1&1 =1, 1&0=0, 0&1=0, 0&1=0

  /*
  00010100
  11110101
-----------
  00010100
   */

  // bitWise OR operator
  print(age3 | 20); // 1|1=1, 1|0=1, 0|1=1, 0|0=0
  /*
  00010100
  11110101
-----------
  11110101
   */

  
}


/*

✅ Main Types of Operators in Dart
🔹 1. Unary Prefix Operators
These operators work with a single operand and appear before the operand.

Examples:

-3     // negation
++a    // pre-increment
--a    // pre-decrement
!true  // logical NOT
~a     // bitwise complement
Purpose:

Change or invert the operand.

Modify the value before it's used in an expression.

🔹 2. Unary Postfix Operators
These work with one operand and appear after the operand.

Examples:

a++    // post-increment
a--    // post-decrement
Purpose:

Return the original value first, then update.

🔹 3. Binary Infix Operators
These are the most common — they operate on two operands, and the operator is written between them.

Examples:


a + b     // addition
a - b     // subtraction
a && b    // logical AND
a || b    // logical OR
a == b    // comparison
a & b     // bitwise AND
a / b     // division
🔹 4. Ternary Operator
Works with three operands, used for simple if-else checks.

Syntax:

condition ? trueValue : falseValue;
Example:


var result = (a > b) ? 'A' : 'B';
🔹 5. Assignment Operators
These are binary infix operators that assign a value to a variable.

Examples:


a = 5;
a += 3;    // a = a + 3
a *= 2;    // a = a * 2
🔹 6. Null-aware Operators
Special binary and postfix operators used for null handling.

Examples:


a ?? b      // return a if not null, else b
a ??= 10    // assign 10 to a only if it is null
a?.b        // safe access to property b of object a
🔹 7. Cascade Operator (..)
A unique postfix-style operator that allows method chaining on the same object.

Example:


var sb = StringBuffer()
  ..write('Hello ')
  ..write('World!');
🔹 8. Spread Operator (..., ...?)
Used in collections to insert multiple elements.

Examples:

var list1 = [1, 2, 3];
var list2 = [...list1, 4, 5];        // Spread
var nullableList = null;
var list3 = [...?nullableList];     // Null-safe spread
📌 Summary Table
Type	Placement	Arity	Example
Unary Prefix	Prefix	1	-a, ++a
Unary Postfix	Postfix	1	a++, a--
Binary Infix	Infix	2	a + b
Ternary	Mixed	3	a ? b : c
Assignment	Infix	2	a += b
Null-aware	Mixed	2	a ?? b, a?.x
Cascade	Postfix	1	a..do()
Spread	Postfix	1	[...list]




*/