import 'package:flutter/material.dart';

class CustomWidgetExample extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text(
          "Day3: Custom Widget",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
