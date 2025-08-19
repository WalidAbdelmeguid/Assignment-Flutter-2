import 'package:assigenmt3/bottom_navigation/setting_page.dart';
import 'package:flutter/material.dart';
import 'favourite_page.dart';
import 'home_page.dart';

class BottomNAV extends StatefulWidget {
  const BottomNAV({super.key});

  @override
  State<BottomNAV> createState() => _BottomNAVState();
}

class _BottomNAVState extends State<BottomNAV> {
  int _selected_index = 0;

  final _pages = const [HomeePage(), FavouritePage(), SettingPage()];

  final List<Color> _appBarColors = [
    Colors.blueAccent,
    Colors.redAccent,
    Colors.purpleAccent,
  ];

  final List<String> _titles = ["Home", "Favourite", "Settings"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _appBarColors[_selected_index],
        title: Text(_titles[_selected_index]),
      ),
      body: _pages[_selected_index],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selected_index,
        selectedItemColor: _appBarColors[_selected_index],
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selected_index = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favourite",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Setting"),
        ],
      ),
    );
  }
}
