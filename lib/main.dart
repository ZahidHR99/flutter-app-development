import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProgressExample(),
    );
  }
}

class ProgressExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Linear Progress Example")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: LinearProgressIndicator(
            color: Colors.blue,       // Progress color
            backgroundColor: Colors.grey[300],
            minHeight: 8,             // Thickness
          ),
        ),
      ),
    );
  }
}
