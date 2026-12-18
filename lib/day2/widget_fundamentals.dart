import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:smart_todo/day2/day2_dart_lab_screen.dart';

class WidgetFundamentals extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    var text = Text.rich(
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
    );
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: "Go Back",
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(
            Icons.arrow_circle_left_outlined,
            color: Colors.white,
          ),
        ),
        title: Text("Widget Fundamentals"),
        backgroundColor: Colors.amber,
      ),
      body: SingleChildScrollView(
        child: Column(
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
            text,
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
            myCustomContainer(),
            Icon(
              Icons.chat,
              color: Colors.teal,
              size: 80,
              fontWeight: FontWeight.w600,
              shadows: [
                Shadow(
                  color: Colors.blueGrey,
                  blurRadius: 10,
                  offset: Offset(20, 20),
                ),
              ],
            ),
            MyImage(),
            CircularProgressIndicator(
              color: Colors.yellow,
              strokeWidth: 40,
            ),
            LinearProgressIndicator(), //android loading
            RefreshProgressIndicator(),
            CupertinoActivityIndicator(
              color: Colors.cyanAccent,
              radius: 40,
            ),
            MaterialButton(
              onPressed: () {},
              color: Colors.red,
              height: 50,
              mouseCursor: SystemMouseCursors.click,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                "Click Me",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // routing to next page
          Navigator.of(context).push(
            CupertinoPageRoute(
              builder: (ctx) {
                return Day2DartLabScreen();
              },
            ),
          );
        },
        backgroundColor: Colors.amber,
        tooltip: "Open Dart Lab",
        child: Icon(Icons.code),
      ),
    );
  }

  Container myCustomContainer() {
    return Container(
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
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            color: Colors.yellow,
            offset: Offset(-10, -10),
            spreadRadius: 10,
            blurStyle: BlurStyle.solid,
          ),
        ],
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
    );
  }
}

class MyImage extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      "assets/passport.jpg",
      width: 200,
      errorBuilder: (b, o, s) {
        return Container(
          height: 200,
          width: 200,
          color: Colors.red.withValues(
            alpha: 0.4,
          ),
          child: Center(
            child: Icon(
              Icons.image_not_supported,
              size: 100,
              color: Colors.red,
            ),
          ),
        );
      },
      fit: BoxFit.cover,
      frameBuilder: (ctx, child, frame, loaded) {
        return Container(
          height: 210,
          width: 210,
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            color: Colors.lightBlue,
            borderRadius: BorderRadius.circular(30),
          ),
          child: child,
        );
      },
    );
  }
}
