import 'bank_account.dart';
import 'client.dart';
import 'savings_bank_account.dart';

class Bank {
  final List<BankAccount> accounts = [];

  BankAccount createAccount(Client client,
      {required bool savings, double initial = 0, double? minBalance}) {
    final BankAccount acc = savings
        ? (minBalance == null
            ? SavingsBankAccount(initial)
            : SavingsBankAccount(initial, minBalance))
        : BankAccount(initial);
    acc.owner = client;
    client.account = acc;
    accounts.add(acc);
    return acc;
  }

  BankAccount? find(int id) {
    for (final a in accounts) {
      if (a.accountId == id) return a;
    }
    return null;
  }
}
