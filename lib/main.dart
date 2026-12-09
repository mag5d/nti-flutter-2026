import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class CardModel {
  final String text;
  final String image;
  const CardModel(this.text, this.image);
}

const items = [
  CardModel('مجلة التكنولوجيا', 'assets/images/drawables/التكنولوجيا.jpg'),
  CardModel('مجلة السياسة', 'assets/images/drawables/السياسة.jpg'),
  CardModel('مجلة السياحة', 'assets/images/drawables/السياحة.jpg'),
  CardModel('مجلة الرياضة', 'assets/images/drawables/الرياضة.jpg'),
  CardModel('مجلة حواء', 'assets/images/drawables/حواء.jpg'),
  CardModel('مجلة الصحة', 'assets/images/drawables/الصحة.png'),
  CardModel('مجلة السيارات', 'assets/images/drawables/السيارات.jpg'),
  CardModel('مجلة الاقتصاد', 'assets/images/drawables/الاقتصاد.jpg'),
  CardModel('مجلة الطهو', 'assets/images/drawables/الطهو.jpg'),
  CardModel('مجلة المعرفة', 'assets/images/drawables/المعرفة.jpg'),
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const Color purple = Color(0xFF8E24AA);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    header('المجلات'),
                    header('الأخبار'),
                  ],
                ),
                for (int i = 0; i < items.length; i += 2)
                  buildRow(items[i], items[i + 1]),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget header(String title) {
    return Expanded(
      child: Container(
        height: 56,
        margin: const EdgeInsets.all(2),
        color: purple,
        alignment: Alignment.center,
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget buildRow(CardModel a, CardModel b) {
    return SizedBox(
      height: 180,
      child: Row(
        children: [
          Expanded(child: CustomCard(model: a)),
          const SizedBox(width: 4),
          Expanded(child: CustomCard(model: b)),
        ],
      ),
    );
  }
}

class CustomCard extends StatelessWidget {
  final CardModel model;
  const CustomCard({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(model.image),
          fit: BoxFit.cover,
        ),
      ),
      alignment: Alignment.bottomRight,
      child: Container(
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        color: const Color(0xCC8E24AA),
        child: Text(
          model.text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}