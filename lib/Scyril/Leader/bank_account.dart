class BankAccount {
  late String owner;
  late double _balance;
  late int _accountNumber;

  // Constructor
  BankAccount({
    required this.owner,
    required int accountNumber,
    double startingBalance = 0,
  }) : _accountNumber = accountNumber,
       _balance = startingBalance;

  //Getter for balance
  double get balance => _balance;

  //Getter and Setter for Account Number(Setter validates input)
  int get accountNumber => _accountNumber;

  set accountNumber(int value){
    if(value <= 0){
      throw ArgumentError('Account Number must be Positive integer.');
    }
    _accountNumber = value;
  }
  //Method 1: Deposite money(must be positive)
  void deposit(double amount){
    if(amount <= 0){
      print('Deposit failed: amount must be positive.');
      return;
    }
    _balance += amount;
    
   print('Deposit: \$${amount.toStringAsFixed(2)}{_balance.toStringAsFixed(2)}');
}
// Method 2: withdraw money (returns true if success)
bool withdraw(double amount) {
if (amount <= 0) {
print('Withdraw failed: amount must be positive.');
return false;
}
if (amount > _balance) {
print('Withdraw failed: insufficient funds.');
return false;
}
_balance -= amount;
print('Withdraw: \$${amount.toStringAsFixed(2)} {_balance.toStringAsFixed(2)}');
return true;
}
// Optional helper method: formatted info
String info() => 'Account #${_accountNumber} (${owner}) {_balance.toStringAsFixed(2)}';
  }

  


