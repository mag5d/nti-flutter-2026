void main() {
  // 1) ثابت لكل الجيم، معروف وقت الـ compile
  const int monthlyFee = 450;

  // 2) بيتحط مرة واحدة بس
  final int memberId = 1024;
  final String memberName = 'maged';

  // 3) السن والوزن والطول
  int age = 24;
  double weight = 63.0;
  double height = 1.68; // بالمتر

  weight = 65.0; // الوزن بعد التغيير

  // 4) حالة الاشتراك
  bool isActive = true;

  // 5) late: القيمة بتتحط في السطر اللي بعده
  late String coachName;
  coachName = 'Captain Ayman';

  // 6) BMI = الوزن ÷ (الطول × الطول)
  double bmi = weight / (height * height);

  // بونص: التصنيف
  String category;
  if (bmi < 18.5) {
    category = 'Underweight';
  } else if (bmi < 25) {
    category = 'Normal';
  } else {
    category = 'Overweight';
  }

  // 7) الكارنيه بالـ interpolation بس
  print('========== GYM CARD ==========');
  print('ID: $memberId | Name: $memberName');
  print('Age: $age | Weight: $weight kg | Height: $height m');
  print('BMI: ${bmi.toStringAsFixed(1)} ($category)');
  print('Coach: $coachName');
  print('Active: $isActive | Monthly fee: $monthlyFee EGP');
  print('==============================');
}
