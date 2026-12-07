void main() {


  var prices = [50, 30, 20];   //هنا مكنش فيه ; , والخطئ هنا syntax error


  var total = 0;
  for (int i = 1; i < prices.length; i++) {


    total += prices[i];  // هنا كان i=0, وده غلط لان ده هيضيف 50+30+20 = 100, وده مش المطلوب 
  }                      // lojecal error




  print('Total: $total');          // expected 100

  var count = 5; 
  count = 'five'; // هنا كان فيه خطأ لان count معرف كـ int, وده غلط لان 'five' string, وده هيعمل error
                  // لازم نخليها dynamic count = 5; // بدل varunt = 5;
                 //syntax error


  print(prices[3]);// هنا كان فيه خطأ لان prices[3] مش موجود, وده هيعمل error, لازم نستخدم prices[prices.length - 1] عشان نجيب آخر عنصر
                   // runtime error

  String? coupon;
  print(coupon.length); // هنا كان فيه خطأ لان coupon معرف كـ String? (nullable), وده هيعمل error لو حاولنا نجيب طولها, لازم نستخدم null-aware operator
  print(coupon?.length); // هنا صح, هيطبع null لو coupon null
                        //syntax error




  double avg = total / prices.length;
  if (avg > 30 || avg < 40) print('medium price'); // هنا كان فيه خطأ لان الشرط ده غلط, لازم نستخدم && بدل || عشان نجيب متوسط السعر بين 30 و 40
}                                                 // logical error