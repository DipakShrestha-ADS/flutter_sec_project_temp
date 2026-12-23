import 'package:flutter/material.dart';
import 'package:smart_todo/widgets/custom_appbar.dart';

class Day3DartLab extends StatelessWidget {
  const new({super.key});

  // Positional Parameter : required on default
  // always add [] on the positional parameter to make it optional
  int calculate(int a, [int? b = 0]) {
    return a + (b ?? 0);
  }

  // Named Parameter: {}, optional in default
  double calculateAreaOfCircle({
    double pi = 3.1415,
    required int radius,
  }) {
    return pi * radius * radius;
  }

  // callback function
  int callBackExample(
    int Function(int value) doubleIt,
    int price,
  ) {
    return doubleIt(price);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: "Custom Widget & Dart Functions",
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // SelectableText( CCAZ)
            Text(
              "Double IT: ${callBackExample((value) {
                return value * value;
              }, 3)}",
            ),
            Text(
              "Calculate without optional value: ${calculate(10)}",
            ),
            Text(
              "Calculate With Optional value: ${calculate(10, 45)}",
            ),
            Text(
              "Area of Circle: ${calculateAreaOfCircle(
                radius: 45,
                pi: 3.141516,
              )}",
            ),
          ],
        ),
      ),
    );
  }
}
