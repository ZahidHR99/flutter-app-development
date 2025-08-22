import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Responsive Grid Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = List.generate(12, (i) => i + 1);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Main Page"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: ResponsiveGridRow(
          children: [
            // Full-width header
            ResponsiveGridCol(
              xs: 12,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Container(
                  height: 100,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.blue[100],
                  ),
                  child: Text(
                    "Welcome to Main Page 👋",
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
              ),
            ),

            // Grid cards
            ...items.map(
                  (n) => ResponsiveGridCol(
                xs: 12,  // 1 column on mobile
                sm: 6,   // 2 columns on small screens
                md: 4,   // 3 columns on medium screens
                lg: 3,   // 4 columns on large screens
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: _CardItem(index: n),
                ),
              ),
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
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
        ),
        child: Center(
          child: Text(
            "Card $index",
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      ),
    );
  }
}
