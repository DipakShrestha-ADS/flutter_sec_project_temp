import 'package:flutter/material.dart';

class CustomListviewSeperated extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.vertical,
      reverse: true,
      itemCount: 1000,
      itemBuilder: (ctx, i) {
        return Container(
          height: 150,
          width: 150,
          color: Colors.blue,
          child: Center(child: Text("index: $i")),
        );
      },
      separatorBuilder: (ctx, i) {
        return SizedBox(
          height: 20,
          child: i%2 == 0 ? Text("hellow this is me") : SizedBox.shrink(),
        );
      },
    );
  }
}
