import 'package:flutter/material.dart';

class CustomGridview extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      //   crossAxisCount: 4,
      //   mainAxisSpacing: 10,
      //   crossAxisSpacing: 5,
      //   childAspectRatio: 1.5
      // ),
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 150,
        mainAxisSpacing: 10,
        crossAxisSpacing: 8,
      ),
      children: List.generate(50, (i) {
        return Container(
        
          color: Colors.yellow,
          child: Text("index; $i"),
        );
      }),
    );
  }
}
