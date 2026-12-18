import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:smart_todo/day2/widget_fundamentals.dart';
import 'package:smart_todo/day3/custom_widget_example.dart';
import 'package:smart_todo/widgets/custom_list_tile.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  new({super.key});

  var titleStyle = TextStyle(
    color: Colors.blueGrey,
    fontWeight: FontWeight.bold,
    fontSize: 20,
  );
  var colonStyle = TextStyle(
    color: Colors.purple,
    fontWeight: FontWeight.w700,
    fontSize: 18,
  );
  var valueStyle = TextStyle(
    color: Colors.teal,
    fontWeight: FontWeight.bold,
    fontSize: 22,
    fontStyle: FontStyle.italic,
  );
  var menus = <String, Widget>{
    "Day1: First Flutter App": const Text("Day 1"),
    "Day2: Widget Fundamental": const WidgetFundamentals(),
    "Day3: Custom Widget": const CustomWidgetExample(),
  };

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Day Menus",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.teal,
        ),
        body: Builder(
          builder: (context) {
            var count = 0;
            return SingleChildScrollView(
              child: Column(
                children: [
                  for (var m in menus.entries)
                    CustomListTileWidget(
                      titleStyle: titleStyle,
                      colonStyle: colonStyle,
                      valueStyle: valueStyle,
                      context: context,
                      title: m.key,
                      subtitle: "N/A",
                      trailing: Icons.arrow_right,
                      leadingText: "${++count}",
                      onPressed: () {
                        Navigator.of(context).push(
                          CupertinoPageRoute(
                            builder: (ctx)=> m.value,
                          ),
                        );
                      },
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
