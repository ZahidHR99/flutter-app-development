import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProgressValueExample(),
    );
  }
}

class ProgressValueExample extends StatefulWidget {
  @override
  _ProgressValueExampleState createState() => _ProgressValueExampleState();
}

class _ProgressValueExampleState extends State<ProgressValueExample> {
  double progress = 0.0;

  @override
  void initState() {
    super.initState();
    _simulateProgress();
  }

  void _simulateProgress() async {
    for (int i = 0; i <= 100; i++) {
      await Future.delayed(Duration(milliseconds: 50));
      setState(() {
        progress = i / 100; // progress from 0.0 → 1.0
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Circular Progress with Value")),
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            CircularProgressIndicator(
              value: progress, // 👈 Progress value (0.0 to 1.0)
              strokeWidth: 6,
              color: Colors.green,
              backgroundColor: Colors.grey[300],
            ),
            Text("${(progress * 100).toInt()}%",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
