import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Card Example")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 6, // 👈 shadow depth
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16), // 👈 rounded corners
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.blue,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  title: Text("Zahid HR",
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  subtitle: Text("Software Engineer"),
                ),
                SizedBox(height: 10),
                Text(
                  "Flutter card with shadow, rounded edges, and content layout. You can customize as you like.",
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
                SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {},
                      child: Text("CANCEL"),
                    ),
                    SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {},
                      child: Text("OK"),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
