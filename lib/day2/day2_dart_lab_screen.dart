import 'package:flutter/material.dart';

class Day2DartLabScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text(
          "Day 2 Dart Lab",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      body: Text("Dart Lab"),
    );
  }
}