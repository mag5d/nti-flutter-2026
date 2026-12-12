import 'package:newss_app/magazine.dart';



const String _path = 'assets/images/drawables';

// الترتيب: يمين ثم شمال، صف ورا صف
const List<Magazine> magazines = [
  Magazine(title: 'مجلة التكنولوجيا', image: '$_path/التكنولوجيا.jpg'),
  Magazine(title: 'مجلة السياسة', image: '$_path/السياسة.jpg'),
  Magazine(title: 'مجلة السياحة', image: '$_path/السياحة.jpg'),
  Magazine(title: 'مجلة الرياضة', image: '$_path/الرياضة.jpg'),
  Magazine(title: 'مجلة حواء', image: '$_path/حواء.jpg'),
  Magazine(title: 'مجلة الصحة', image: '$_path/الصحة.png'),
  Magazine(title: 'مجلة السيارات', image: '$_path/السيارات.jpg'),
  Magazine(title: 'مجلة الاقتصاد', image: '$_path/الاقتصاد.jpg'),
  Magazine(title: 'مجلة المعرفة', image: '$_path/المعرفة.jpg'),
  Magazine(title: 'مجلة الطهى', image: '$_path/الطهى.jpg'),
];