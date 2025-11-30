import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const LayoutExemplo(),
    );
  }
}

class LayoutExemplo extends StatelessWidget {
  const LayoutExemplo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Layout com Row e Column'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: const <Widget>[
            // 1ª Coluna
            Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(Icons.call, color: Colors.blue, size: 40),
                Text('Call'),
              ],
            ),
            // 2ª Coluna
            Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(Icons.directions, color: Colors.green, size: 40),
                Text('Route'),
              ],
            ),
            // 3ª Coluna
            Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(Icons.share, color: Colors.purple, size: 40),
                Text('Share'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}