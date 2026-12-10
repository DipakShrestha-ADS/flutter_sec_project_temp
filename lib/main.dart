import 'package:flutter/material.dart';
import 'package:smart_todo/day2/widget_fundamentals.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WidgetFundamentals(),
    );
  }
}