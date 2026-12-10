import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: false,
          title: Text(
            "My First App",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.indigo,
          // right side of the appbar
          actions: [
            Text("Hello Sir,",
              style: TextStyle(color: Colors.white),
            ),
            IconButton(
              onPressed: (){},
              icon: Icon(Icons.logout, color: Colors.red,),
            ),
          ],
          leading: IconButton(
            onPressed: (){},
            icon: Icon(Icons.menu, color: Colors.white,),
          ),
          shadowColor: Colors.amber,
          elevation: 4,
          shape: RoundedRectangleBorder(
            // borderRadius: BorderRadius.only(
            //   bottomLeft: Radius.circular(20),
            //   bottomRight: Radius.circular(20),
            // ),
            borderRadius: BorderRadius.circular(30),
            side: BorderSide(
              color: Colors.orange,
              width: 3,
            ),
          ),
        ),
        body: Text("This is content"),
        floatingActionButton: FloatingActionButton(
          onPressed: (){},
          shape: CircleBorder(),
          backgroundColor: Colors.indigoAccent,
          child: Icon(Icons.add, color: Colors.white,),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      ),
    );
  }
}