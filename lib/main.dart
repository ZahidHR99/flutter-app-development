import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AspectRatio & FractionallySizedBox',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const AspectAndFractionalScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class AspectAndFractionalScreen extends StatelessWidget {
  const AspectAndFractionalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AspectRatio + FractionallySizedBox')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Constrain overall content to a readable max width on large screens
          final maxContentWidth = 700.0;

          return Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: maxContentWidth,
                // keep some vertical breathing room
                maxHeight: constraints.maxHeight,
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // ---- AspectRatio example (16:9) ----
                    AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(width: 2),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Colors.indigoAccent, Colors.lightBlueAccent],
                          ),
                        ),
                        child: const Center(
                          child: Text(
                            '16:9 AspectRatio',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // ---- FractionallySizedBox example ----
                    Expanded(
                      child: Center(
                        child: FractionallySizedBox(
                          widthFactor: 0.8,  // 80% of parent's width
                          heightFactor: 0.3, // 30% of parent's height inside this area
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: const [
                                BoxShadow(
                                  blurRadius: 12,
                                  spreadRadius: 1,
                                  offset: Offset(0, 6),
                                  color: Colors.black12,
                                )
                              ],
                              border: Border.all(color: Colors.indigo, width: 1.5),
                            ),
                            child: const Center(
                              child: Text(
                                'FractionallySizedBox\n80% width • 30% height',
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
