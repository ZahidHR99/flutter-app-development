import 'package:flutter/material.dart';
import 'package:flutter_bootstrap/flutter_bootstrap.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Flutter Bootstrap Demo",
      home: const MainPage(),
    );
  }
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Init bootstrap context
    bootstrapGridParameters(gutterSize: 16);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter Bootstrap Layout"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: BootstrapContainer(
          fluid: true, // full-width container
          children: <Widget>[
            /// Row 1: Full-width header
            BootstrapRow(
              children: [
                BootstrapCol(
                  sizes: 'col-12',
                  child: Container(
                    height: 120,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.blue[100],
                    ),
                    child: const Text(
                      "Welcome 👋 Main Page with flutter_bootstrap",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// Row 2: Responsive grid of cards
            BootstrapRow(
              children: List.generate(12, (i) {
                return BootstrapCol(
                  sizes: 'col-12 col-sm-6 col-md-4 col-lg-3', // Responsive breakpoints
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: _CardItem(index: i + 1),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardItem extends StatelessWidget {
  final int index;
  const _CardItem({required this.index});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 2,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 120,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Text(
          "Card $index",
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
