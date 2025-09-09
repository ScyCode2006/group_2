class Name{
  //private attribute
  late String _name;
  late String _breed;
  late int _age;

  Name(this._name, this._breed, this._age);

  //getter and setter for _name attribute
  String get name => _name;

  set name(String newName){
    _name = newName;
  }
}
