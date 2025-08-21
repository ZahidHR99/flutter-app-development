import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flexible Example',
      theme: ThemeData(colorSchemeSeed: Colors.deepPurple, useMaterial3: true),
      home: const FlexibleScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class FlexibleScreen extends StatelessWidget {
  const FlexibleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Flexible UI Example")),
      body: Column(
        children: [
          // Header - fixed height
          Container(
            height: 80,
            color: Colors.deepPurple,
            child: const Center(
              child: Text(
                "Header (fixed height)",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ),

          // Content area with Flexible widgets
          Flexible(
            flex: 2,
            child: Container(
              color: Colors.amber,
              child: const Center(child: Text("Flexible (flex: 2)")),
            ),
          ),
          Flexible(
            flex: 1,
            child: Container(
              color: Colors.lightGreen,
              child: const Center(child: Text("Flexible (flex: 1)")),
            ),
          ),
          Flexible(
            flex: 1,
            fit: FlexFit.loose, // child can take less space if it wants
            child: Container(
              height: 60, // this works because of FlexFit.loose
              color: Colors.redAccent,
              child: const Center(child: Text("Flexible loose (flex: 1)")),
            ),
          ),

          // Footer - fixed height
          Container(
            height: 60,
            color: Colors.blueGrey,
            child: const Center(
              child: Text(
                "Footer (fixed height)",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
