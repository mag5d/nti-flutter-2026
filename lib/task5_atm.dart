import 'dart:io';

// 1) الرصيد وكشف العمليات برا الـ functions
double balance = 1000;
List<String> history = [];

// 5) رسوم 1% على التحويل بس (arrow function)
double fee(double amount) => amount * 0.01;

// 2) إيداع: يرفض الصفر والسالب
void deposit(double amount) {
  if (amount <= 0) {
    print('X Amount must be greater than zero');
    return;
  }
  balance += amount;
  history.add('Deposit $amount');
  print('OK Deposited $amount. Your balance is $balance');
}

// 3) سحب: يرجّع نجحت ولا لأ
bool withdraw(double amount) {
  if (amount <= 0) {
    print('X Amount must be greater than zero');
    return false;
  }
  if (amount > balance) {
    print('X Insufficient balance. Your balance is $balance');
    return false;
  }
  balance -= amount;
  history.add('Withdraw $amount');
  print('OK Withdrew $amount. Your balance is $balance');
  return true;
}

// 4) تحويل: named + required، والـ note اختياري
void transfer({
  required String toAccount,
  required double amount,
  String? note,
}) {
  if (amount <= 0) {
    print('X Amount must be greater than zero');
    return;
  }
  double f = fee(amount);
  if (amount + f > balance) {
    print('X Insufficient balance. Your balance is $balance');
    return;
  }
  balance -= amount + f;
  history.add('Transfer $amount to $toAccount (fee $f)');

  String message = 'OK Transferred $amount to $toAccount (fee $f)';
  if (note != null && note.isNotEmpty) {
    message += ' - note: $note';
  }
  print(message);
}

// 8) قراءة مبلغ بأمان: ترجّع null لو المستخدم كتب حروف
double? readAmount(String label) {
  stdout.write('$label: ');
  String? input = stdin.readLineSync();
  try {
    return double.parse(input!.trim());
  } catch (e) {
    print('X Please enter a number');
    return null;
  }
}

void main() {
  String choice;
  int failedWithdrawals = 0; // للبونص
  bool cardSwallowed = false;

  // 7) المنيو بـ do-while
  do {
    print('\n1) Deposit  2) Withdraw  3) Transfer  4) Balance  5) History  0) Exit');
    stdout.write('> ');
    choice = (stdin.readLineSync() ?? '').trim();

    switch (choice) {
      case '1':
        double? amount = readAmount('Amount');
        if (amount != null) deposit(amount);
        break;

      case '2':
        double? amount = readAmount('Amount');
        if (amount != null) {
          if (withdraw(amount)) {
            failedWithdrawals = 0;
          } else {
            failedWithdrawals++;
            if (failedWithdrawals == 3) {
              print('X 3 failed attempts. The machine kept your card 💳');
              cardSwallowed = true;
            }
          }
        }
        break;

      case '3':
        stdout.write('To account: ');
        String toAccount = (stdin.readLineSync() ?? '').trim();
        double? amount = readAmount('Amount');
        if (amount != null && toAccount.isNotEmpty) {
          stdout.write('Note (optional): ');
          String note = (stdin.readLineSync() ?? '').trim();
          transfer(
            toAccount: toAccount,
            amount: amount,
            note: note.isEmpty ? null : note,
          );
        }
        break;

      case '4':
        print('Your balance is $balance');
        break;

      case '5':
        print(history);
        break;

      case '0':
        print('Bye 👋');
        break;

      default:
        print('X Invalid choice');
    }
  } while (choice != '0' && !cardSwallowed);
}
