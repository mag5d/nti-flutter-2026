import 'bank_account.dart';

class SavingsBankAccount extends BankAccount {
  static const double defaultMinBalance = 1000;
  static const double minDeposit = 100;

  double minimumBalance;

  /// Initial balance must be >= minimum balance (default 1000 L.E.).
  SavingsBankAccount(double initialBalance,
      [this.minimumBalance = defaultMinBalance])
      : super(initialBalance) {
    if (initialBalance < minimumBalance) {
      throw ArgumentError(
          'Initial balance must be >= minimum balance ($minimumBalance)');
    }
  }

  @override
  String get type => 'Savings (min balance $minimumBalance)';

  /// Cannot go below the minimum balance.
  @override
  bool withdraw(double amount) {
    if (amount <= 0 || balance - amount < minimumBalance) return false;
    return super.withdraw(amount);
  }

  /// Deposits must be at least 100.
  @override
  bool deposit(double amount) {
    if (amount < minDeposit) return false;
    return super.deposit(amount);
  }
}
