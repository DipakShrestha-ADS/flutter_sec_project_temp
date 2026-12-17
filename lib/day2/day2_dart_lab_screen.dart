import 'package:flutter/material.dart';

class Day2DartLabScreen extends StatelessWidget {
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
      body: SingleChildScrollView(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            // mainAxisSize: MainAxisSize.max,
            children: [
              Text(
                "Dart Code Here",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              Row(
                children: [
                  Text(
                    "Date Time",
                    style: titleStyle,
                  ),
                  Text(
                    ":",
                    style: colonStyle,
                  ),
                  Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${DateTime.now()}",
                        style: valueStyle,
                      ),
                      Text(
                        "Today",
                        style: titleStyle.copyWith(
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              customListTile(
                context,
                leadingText: "1.",
                title: "Flutter",
                subtitle: "Sdk: software development kit",
                trailing: Icons.flutter_dash,
              ),
              customListTile(
                context,
                leadingText: "2.",
                title: "Dart",
                subtitle: "Programming Language",
                trailing: Icons.code,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Card customListTile(
    BuildContext context, {
    String? leadingText,
    String? title,
    String? subtitle,
    IconData? trailing,
    String? toastMsg,
  }) {
    return Card(
      elevation: 8,
      color: Colors.white,
      child: ListTile(
        leading: Text(
          leadingText ?? "N/A",
          style: titleStyle,
        ),
        title: Text(
          title ?? "Title here...",
          style: colonStyle,
        ),
        subtitle: Text(
          subtitle ?? "Subtitle here...",
          style: valueStyle,
        ),
        trailing: Icon(
          trailing ?? Icons.disabled_by_default,
        ),
        onTap: () {
          debugPrint("list tapped");
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(
            SnackBar(
              content: Text(
                toastMsg ?? "No any message to show",
                style: colonStyle,
              ),
              backgroundColor: Colors.lightBlue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              dismissDirection: DismissDirection.up,
              showCloseIcon: true,
            ),
          );
        },
      ),
    );
  }
}
