import 'dart:io';

void main() {
  // 1) المنيو: اسم الصنف -> السعر
  final Map<String, int> menu = {
    'Koshary large': 40,
    'Rice pudding': 20,
    'Pepsi': 15,
    'Hummus extra': 5,
  };

  int total = 0;
  final List<String> ordered = [];
  String? priciestName;
  int priciestPrice = 0;

  // 2) لف على المنيو واسأل عن الكمية
  for (final entry in menu.entries) {
    stdout.write('${entry.key} (${entry.value} EGP) - qty? ');
    final input = stdin.readLineSync();

    // 3) لو الإدخال مش رقم (أو null) نعتبره صفر
    int qty = int.tryParse(input?.trim() ?? '') ?? 0;
    if (qty < 0) qty = 0; // حماية من الأرقام السالبة

    // 4) نخزن الأصناف المطلوبة بس
    if (qty > 0) {
      ordered.add('${entry.key} x$qty');
      total += entry.value * qty;

      // تحديد أغلى صنف
      if (entry.value > priciestPrice) {
        priciestPrice = entry.value;
        priciestName = entry.key;
      }
    }
  }

  if (ordered.isEmpty) {
    print('No items ordered.');
    return;
  }

  // 5) خصم 10% لو الإجمالي أكبر من 200 (حساب بأعداد صحيحة)
  if (total > 200) {
    final discount = total ~/ 10;
    total -= discount;
    print('Discount 10%: -$discount EGP');
  }

  // 6) المبلغ المدفوع
  stdout.write('Paid: ');
  final paid = int.tryParse(stdin.readLineSync()?.trim() ?? '') ?? 0;

  print('----- RECEIPT -----');
  print('Items: $ordered');
  print('Total: $total EGP');

  if (paid < total) {
    print('Paid: $paid -> Not enough! Missing ${total - paid} EGP');
    return;
  }

  int change = paid - total;
  print('Paid: $paid -> Change: $change');

  // تقسيم الفكة بـ ~/ و %
  final n50 = change ~/ 50;
  change = change % 50;
  final n10 = change ~/ 10;
  change = change % 10;
  final n5 = change ~/ 5;
  final n1 = change % 5;

  print('Change in notes: 50 x $n50, 10 x $n10, 5 x $n5, 1 x $n1');

  // طباعة أغلى صنف
  print('Priciest item: $priciestName ($priciestPrice EGP)');
}
