import 'package:flutter/material.dart';

class CustomListviewBuilder extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 50,
      padding: EdgeInsets.only(
        bottom: 100,
      ),
      // shrinkWrap: true,
      // physics: NeverScrollableScrollPhysics(),
      itemBuilder: (ctx, i) {
        return Container(
          height: 150,
          width: 150,
          color: Colors.blue,
          margin: EdgeInsets.symmetric(vertical: 5),
          child: Center(
            child: Text("index: $i"),
          ),
        );
      },
    );
  }
}
