import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pass Data Example',
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final String message = "Hello from Home Page!";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Page")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // 👇 Passing data when navigating
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailPage(data: message),
              ),
            );
          },
          child: Text("Go to Detail Page"),
        ),
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final String data; // 👈 Receive data

  // 👇 Constructor to accept data
  DetailPage({required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Page")),
      body: Center(
        child: Text(
          "Received: $data",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
