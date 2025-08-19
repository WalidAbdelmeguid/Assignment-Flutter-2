import 'package:flutter/material.dart';

class HomeePage extends StatelessWidget {
  const HomeePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.home, size: 80, color: Colors.blueAccent),
          SizedBox(height: 20),
          Text(
            "Welcome Home!",
            style: TextStyle(fontSize: 24, color: Colors.blueAccent),
          ),
          SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            icon: Icon(Icons.explore),
            label: Text("Explore"),
          ),
        ],
      ),
    );
  }
}
