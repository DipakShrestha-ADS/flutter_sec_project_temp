import 'package:flutter/material.dart';

class WidgetFundamentals extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Widget Fundamentals"),
        backgroundColor: Colors.amber,
      ),
      body: Column(
        children: [
          Text(
            "My Name : Dipak Shrestha",
            style: TextStyle(
              color: Colors.red,
              fontSize: 60,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic,
              shadows: [
                Shadow(
                  color: Colors.lightBlue,
                  offset: Offset(-5, -5),
                  blurRadius: 2,
                ),
                Shadow(
                  color: Colors.purpleAccent,
                  offset: Offset(10, 8),
                  blurRadius: 5,
                ),
              ],
            ),
          ),
          Text.rich(
            TextSpan(
              text: "My Name: ",
              style: TextStyle(
                color: Colors.orange,
              ),
              children: [
                TextSpan(
                  text: "Dipak ",
                  style: TextStyle(color: Colors.purple),
                ),
                TextSpan(
                  text: "Shrestha",
                  style: TextStyle(color: Colors.red),
                ),
              ],
            ),
            style: TextStyle(
              color: Colors.teal,
              fontSize: 30,
            ),
          ),
          SizedBox(
            height: 50,
            width: 50,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.green,
              ),
            ),
          ),
          // blood_link
          Container(
            height: 200,
            width: 200,
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              color: Colors.yellow,
              border: Border.all(
                color: Colors.red,
                width: 3,
              ),
              // borderRadius: BorderRadius.only(
              //   topLeft: Radius.circular(20),
              //   bottomRight: Radius.circular(40),
              // ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [],
              gradient: LinearGradient(
                colors: [
                  Colors.red,
                  Colors.blue,
                  Colors.purple,
                ],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.amber,
        tooltip: "Open Dart Lab",
        child: Icon(Icons.code),
      ),
    );
  }
}
