import 'package:flutter/material.dart';
import 'style.dart'; // import helper file

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = AppStyle.screenWidth(context);
    var height = AppStyle.screenHeight(context);
    var orientation = AppStyle.screenOrientation(context);
    var bgColor = AppStyle.deviceColor(context);

    return Scaffold(
      backgroundColor: bgColor, // ✅ color changes based on device
      appBar: AppBar(
        title: const Text("Home"),
        backgroundColor: bgColor,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Screen Width = $width'),
            Text('Screen Height = $height'),
            Text('Screen Orientation = $orientation'),
            Text('Device Type = ${AppStyle.isMobile(context) ? "Mobile" : "Desktop"}'),
          ],
        ),
      ),
    );
  }
}
