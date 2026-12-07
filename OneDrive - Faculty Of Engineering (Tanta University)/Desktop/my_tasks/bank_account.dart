import 'client.dart';

class BankAccount {
  static int _nextId = 1; // auto-generated unique IDs

  final int accountId;
  double _balance;
  Client? owner; // account -> client

  // Constructor 1: sets the balance to a given value
  BankAccount(double balance)
      : accountId = _nextId++,
        _balance = balance;

  // Constructor 2: no-argument, balance = 0
  BankAccount.empty() : this(0);

  double get balance => _balance;
  set balance(double value) => _balance = value;

  String get type => 'Basic';

  /// Withdraws if the amount is positive and the balance is sufficient.
  bool withdraw(double amount) {
    if (amount <= 0 || amount > _balance) return false;
    _balance -= amount;
    return true;
  }

  /// Deposits a positive amount.
  bool deposit(double amount) {
    if (amount <= 0) return false;
    _balance += amount;
    return true;
  }

  @override
  String toString() =>
      'Account ID: $accountId | Type: $type | Balance: $_balance L.E.'
      '${owner != null ? "\n  Owner -> $owner" : ""}';
}
