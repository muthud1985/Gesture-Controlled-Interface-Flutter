import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: GestureScreen(),
    );
  }
}

class GestureScreen extends StatefulWidget {
  @override
  _GestureScreenState createState() => _GestureScreenState();
}

class _GestureScreenState extends State<GestureScreen> {
  String message = "Perform a Gesture";
  Color boxColor = Colors.blue;

  void onTap() {
    setState(() {
      message = "Tapped!";
    });
  }

  void onLongPress() {
    setState(() {
      boxColor = Colors.red;
      message = "Long Pressed!";
    });
  }

  void onSwipe() {
    setState(() {
      message = "Swiped!";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Gesture App")),
      body: Center(
        child: GestureDetector(
          onTap: onTap,
          onLongPress: onLongPress,
          onHorizontalDragEnd: (details) => onSwipe(),
          child: Container(
            width: 200,
            height: 200,
            color: boxColor,
            child: Center(
              child: Text(
                message,
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ),
        ),
      ),
    );
  }
}