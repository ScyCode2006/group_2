class account {
   int _accountNumber;
   double _balance;

  account(this._accountNumber, this._balance);

  int get accountNumber => _accountNumber;

  set accountNumber(int newaccountNumber){
    _accountNumber = newaccountNumber;
  }
  double get balance => _balance;

  set balance(double newbalance){
    _balance = newbalance;
  }
}