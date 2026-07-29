import 'package:flutter/material.dart';

/// App entry point. Replaced by full Firebase + [CineScopeApp] setup in Phase 5.
void main() {
  runApp(const CineScopeApp());
}

/// Minimal placeholder until `lib/app/app.dart` is implemented.
class CineScopeApp extends StatelessWidget {
  const CineScopeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'CineScope',
      home: Scaffold(
        body: Center(
          child: Text('CineScope'),
        ),
      ),
    );
  }
}
