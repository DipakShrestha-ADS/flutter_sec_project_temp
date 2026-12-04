import 'package:flutter/material.dart';

class CustomGridviewBuilder extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: 400,
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 200,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        // mainAxisExtent: 40,
      ),
      itemBuilder: (context, index) {
        return Container(
          color: Colors.deepPurple,
          child: Center(
            child: Text(
              "Index: $index",
              style: TextStyle(color: Colors.white),
            ),
          ),
        );
      },
    );
  }
}
