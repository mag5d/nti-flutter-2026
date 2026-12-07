import 'dart:io';

import 'bank.dart';
import 'bank_account.dart';
import 'client.dart';

final bank = Bank();

String ask(String prompt) {
  stdout.write(prompt);
  final line = stdin.readLineSync();
  if (line == null) exit(0); // no input available -> stop
  return line.trim();
}

double askDouble(String prompt) {
  final v = double.tryParse(ask(prompt));
  if (v == null) throw ArgumentError('Invalid number entered.');
  return v;
}

BankAccount? pick() {
  final id = int.tryParse(ask('Account ID: '));
  final acc = id == null ? null : bank.find(id);
  if (acc == null) print('Account not found.');
  return acc;
}

void create() {
  final c = Client(ask('Client name: '), ask('Address: '), ask('Phone: '));
  final savings = ask('Account type (1=Basic, 2=Savings): ') == '2';
  double initial = 0;
  double? min;
  if (savings) {
    initial = askDouble('Initial balance: ');
    final m = ask('Minimum balance (Enter for default 1000): ');
    if (m.isNotEmpty) {
      min = double.tryParse(m);
      if (min == null) throw ArgumentError('Invalid number entered.');
    }
  } else {
    final b = ask('Initial balance (Enter for 0): ');
    if (b.isNotEmpty) {
      final v = double.tryParse(b);
      if (v == null) throw ArgumentError('Invalid number entered.');
      initial = v;
    }
  }
  final acc = bank.createAccount(c,
      savings: savings, initial: initial, minBalance: min);
  print('Account created with ID ${acc.accountId}');
}

void listAll() {
  if (bank.accounts.isEmpty) {
    print('No accounts yet.');
    return;
  }
  bank.accounts.forEach(print);
}

void details() {
  final a = pick();
  if (a != null) print(a);
}

void withdraw() {
  final a = pick();
  if (a == null) return;
  final ok = a.withdraw(askDouble('Amount: '));
  print(ok
      ? 'Withdrawal successful. Balance: ${a.balance}'
      : 'Withdrawal refused (insufficient funds / below minimum balance / invalid amount).');
}

void deposit() {
  final a = pick();
  if (a == null) return;
  final ok = a.deposit(askDouble('Amount: '));
  print(ok
      ? 'Deposit successful. Balance: ${a.balance}'
      : 'Deposit refused (invalid amount, or savings deposit < 100).');
}

void main() {
  while (true) {
    print('\n===== BANK MENU =====');
    print('1. Create account');
    print('2. List all accounts');
    print('3. Display account details');
    print('4. Withdraw');
    print('5. Deposit');
    print('0. Exit');
    try {
      switch (ask('Choice: ')) {
        case '1':
          create();
          break;
        case '2':
          listAll();
          break;
        case '3':
          details();
          break;
        case '4':
          withdraw();
          break;
        case '5':
          deposit();
          break;
        case '0':
          return;
        default:
          print('Invalid choice.');
          break;
      }
    } on ArgumentError catch (e) {
      print('Error: ${e.message}');
    }
  }
}
