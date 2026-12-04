import 'package:flutter/material.dart';

class CustomListviewBuilder extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 1000,
      itemBuilder: (ctx, i) {
        return Container(
          height: 150,
          width: 150,
          color: Colors.blue,
          child: Center(
            child: Text("index: $i"),
          ),
        );
      },
    );
  }
}
