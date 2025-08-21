import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expanded Example',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const ExpandedScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ExpandedScreen extends StatelessWidget {
  const ExpandedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Expanded UI Example")),
      body: Column(
        children: [
          // Top section takes 1/3 of screen
          Expanded(
            flex: 1,
            child: Container(
              color: Colors.indigo,
              child: const Center(
                child: Text(
                  "Top (flex: 1)",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
          ),

          // Middle section takes 2/3 of screen
          Expanded(
            flex: 2,
            child: Container(
              color: Colors.blueAccent,
              child: Column(
                children: [
                  // Inside middle, Row with 3 expanded boxes
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            color: Colors.orange,
                            child: const Center(child: Text("1")),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            color: Colors.green,
                            child: const Center(child: Text("2")),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            color: Colors.red,
                            child: const Center(child: Text("3")),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Container(
                      color: Colors.lightBlue,
                      child: const Center(child: Text("Row below")),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom section takes 1/3 of screen
          Expanded(
            flex: 1,
            child: Container(
              color: Colors.teal,
              child: const Center(
                child: Text(
                  "Bottom (flex: 1)",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
