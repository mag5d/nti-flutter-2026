import 'package:flutter/material.dart';
import 'package:newss_app/magazine_card.dart';
import 'package:newss_app/magazines_data.dart';
import 'package:newss_app/top_tabs.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            TopTabs(
              selected: _tab,
              onChanged: (i) => setState(() => _tab = i),
            ),
            Expanded(
              child: _tab == 0
                  ? GridView.builder(
                      padding: const EdgeInsets.all(5),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 5,
                        mainAxisSpacing: 5,
                        childAspectRatio: 1.2,
                      ),
                      itemCount: magazines.length,
                      itemBuilder: (context, i) =>
                          MagazineCard(magazine: magazines[i]),
                    )
                  : const Center(child: Text('لسه مفيش أخبار')),
            ),
          ],
        ),
      ),
    );
  }
}
