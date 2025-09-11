class Animals{
  //private attribute
  String _name;
  String _breed;
  int _age;

//constractor
  Animals(this._name, this._breed, this._age);

  //getter and setter for _name and _breed attribute
  String get name => _name;
  String get breed => _breed;

  set name(String value){
    if(value.isNotEmpty){
      _name = value;
    }  
  }

  set breed(String value){
  if(value.isNotEmpty){
    _breed = value;
  }
 }
}

