// lib/main.dart
import 'package:group_2/Task3/Hamster.dart';

import 'Cat.dart';
import 'Dog.dart';
import 'BaseClass.dart';

void main () {
//contractor
Dog myDog = Dog("Yuno", "Husky", 19);

//use encapsulated properties
myDog.bark();
print("Dog's name: ${myDog.name}");
print("Dog's breed: ${myDog.breed}");
print("Dog's age: ${myDog.age}");

//update age using setter
myDog.age = 5;
myDog.bark();

//invalid age
myDog.age = -1;

print("\n");

//contractor
Cat myCat = Cat("Arch", "Ginger", 10);

//use encapsulated properties
myCat.climb();
print("Cat name: ${myCat.name}");
print("Cat breed: ${myCat.breed}");
print("Cat age: ${myCat.age}");

//update age using setter
myCat.age = 5;
myCat.climb();

//invalid age
myCat.age = -1;

print("\n");

//contractor
Hamster myHamster = Hamster("Mark", "Brown", 10);

//use encapsulated properties
myHamster.speak();
print("Cat name: ${myHamster.name}");
print("Cat breed: ${myHamster.breed}");
print("Cat age: ${myHamster.age}");

//update age using setter
myHamster.age = 5;
myHamster.speak();

//invalid age
myHamster.age = -1;
}

