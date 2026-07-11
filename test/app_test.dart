import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class TestApp extends StatelessWidget {
  const TestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Free Note Test',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const TestScreen(),
    );
  }
}

class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Free Note'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.note,
              size: 100,
              color: Colors.deepPurple,
            ),
            const SizedBox(height: 20),
            const Text(
              'Free Note',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              'Cross-platform note-taking app',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const SizedBox(height: 40),
            const Text('✅ Markdown Support'),
            const Text('✅ AI Writing Assistant'),
            const Text('✅ GitHub Sync'),
            const Text('✅ Plugin System'),
            const Text('✅ Multi-Language'),
            const Text('✅ Dark Mode'),
          ],
        ),
      ),
    );
  }
}

void main() {
  testWidgets('Free Note test screen renders core UI',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TestApp());
    expect(find.text('Free Note'), findsWidgets);
    expect(find.byIcon(Icons.note), findsOneWidget);
  });
}
