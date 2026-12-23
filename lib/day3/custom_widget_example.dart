import 'dart:nativewrappers/_internal/vm/lib/math_patch.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:smart_todo/day3/day3_dart_lab.dart';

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
      body: Column(
        children: [
          // expanded example
          Row(
            children: [
              Icon(
                Icons.assignment_rounded,
              ),
              Expanded(
                child: Text(
                  "Expanded Widget",
                  textAlign: TextAlign.center,
                ),
              ),
              Icon(Icons.airport_shuttle),
            ],
          ),
          // Expanded: flex property
          Row(
            children: [
              Expanded(flex: 3, child: Container(color: Colors.red,height: 80,)),
              Flexible(child: Container(color: Colors.yellow, height: 80,))
            ],
          ),
          // spacer
          Row(
            children: [
              Text("Number: "),
              const Spacer(),
              Text("39837282737")
            ],
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            CupertinoPageRoute(
              builder: (ctx) => Day3DartLab(),
            ),
          );
        },
        tooltip: "Go To Day3 Dart Lab",
        child: Icon(
          Icons.code,
        ),
      ),
    );
  }
}
