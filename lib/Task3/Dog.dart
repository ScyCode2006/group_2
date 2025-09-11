import 'BaseClass.dart';

class Dog extends Animals{
late int _age; //encapsulated
late String _breed;

//Constractor
Dog(String name, String breed, this._age)
    : _breed = breed,  // initialize _breed here
      super(name, breed, 0);


//getter
int get age =>_age;
  String get breed =>_breed;

//setter
set age(int value){
  if(value >= 0){
    _age = value;
      }else{
        print("Age cannot negative");
      }
}
  void bark(){
    print("${super.name} says: Bark Bark! I am a $_breed breed and I am $_age");
  }

}