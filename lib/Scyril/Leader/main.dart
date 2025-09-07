import 'account.dart';
import 'bank_account.dart';
import 'savings_account.dart';

void main() {
print('Demo: Base BankAccount---');
var base = BankAccount(owner: 'Alice', accountNumber: 1001,
startingBalance: 100.0);
print(base.info());
base.deposit(50); // valid deposit
base.withdraw(30); // valid withdraw
base.withdraw(200); // should fail: insufficient funds
print('Balance getter: \$${base.balance.toStringAsFixed(2)}');

print('\n--- Change accountNumber via setter (valid) ---');
try {
base.accountNumber = 2002; // valid
print('New account number: ${base.accountNumber}');
} catch (e) {
print('Setter error: $e');
}

print('\n--- Attempt invalid accountNumber (should throw) ---');
try {
base.accountNumber = -5; // invalid: demonstrates setter

} catch (e) {
print('Caught error when setting account number: $e');
}

print('\n--- Demo: SavingsAccount (derived) ---;');
var sav = SavingsAccount(owner:'Bob', accountNumber: 3001,
startingBalance: 200.0, interestRate: 1.5);
print(sav.savingsInfo());
print(sav.info());
sav.applyMonthlyInterest(); // unique method uses deposit()
sav.withdraw(50); // overridden withdraw adds fee
sav.withdraw(1000); // will fail, but with fee added
sav.deposit(25);
print('Final balances: ${base.owner}: \$${base.balance.toStringAsFixed(2)}, ${sav.owner}:\$${sav.balance.toStringAsFixed(2)}');
}