// lib/main.dart

// Base Animal class
class Animal {
  late String name;
  late String breed;
  late int age;

  // Constructor to initialize the Animal object
  Animal(this.name, this.breed, this.age);

  // Method to display info about the Animal
  void displayInfo() {
    print("$name is a $breed breed and is $age years old (Cat).");
  }
}

// Derived Class Dog
class Dog extends Animal {
  // Constructor to initialize the Animal object
  Dog(String name, String breed, int age) : super(name, breed, age);

  // Overriding the displayInfo method for Dog class
  @override
  void displayInfo() {
    print("$name is a $breed breed and is $age years old (Dog).");
  }
}

// Derived Class Chicken
class Chicken extends Animal{
   // Constructor to initialize the Animal object
   Chicken(String name, String breed) : super(name,breed, 0);

   // Overriding the displayInfo method for Dog class
   @override
  void displayInfo() {
    print("$name is a $breed breed (Chicken).");
    
  }
}

// Entry point of the Dart program
void main() {

  // Creating an instance of Animal class
  Animal myPet = Animal("Scy", "Ginger", 19);
  // Output the pet's info
  myPet.displayInfo();
  
  // Create an instance of Dog class
  Dog myDog = Dog("Marky", "Husky", 20);
  // Output the dog info using the overridden method
  myDog.displayInfo();

  // Create an instance of Dog class
  Chicken myChicken = Chicken("Jeren", "Hen");
  //output the chicken info using overridden method
  myChicken.displayInfo();
}
