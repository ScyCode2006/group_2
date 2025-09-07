import 'bank_account.dart';

//lib/savings_account.dart
//Derived class: SavingAccount
// - extends BankAccount
// - adds unique property 'interestRate' and unique method applyMonthlyInterest()
// - overrides withdraw() to add a small fee (demonstrate override + super)
 
 class SavingsAccount extends BankAccount{
  double interestRate;
  
  SavingsAccount({
    required String owner,
    required int accountNumber,
    double startingBalance = 0,
    this.interestRate = 1.0,
  }) : super(owner: owner, accountNumber: accountNumber, startingBalance: startingBalance);

    //Unique method: apply interest by calling deposit()
    void applyMonthlyInterest() {
      if (interestRate <= 0) {
        print('Interest not applied: interest rate must be positive.');
        return;
      }
        double interest = balance * (interestRate / 100.0);
        deposit(interest);
        print('Applied ${interestRate.toStringAsFixed(2)}% interest:\$${interest.toStringAsFixed(2)} added.');
    }
    @override
    bool withdraw(double amount) {
      const double fee = 1.00;
      print('SavingsAccount: attempting to withdraw \$${amount.toStringAsFixed(2)} (fee \$${fee.toStringAsFixed(2)})');
      return super.withdraw(amount + fee);
    }

    String savingsInfo() => 'SavingsAccount(${owner}) -Rate: ${interestRate.toStringAsFixed(2)}%';
}
