import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false, // banner de debug
      home: StatelessWidgetExemplo("Olá Flutter - MaterialApp"),
    ),
  );
}

class StatelessWidgetExemplo extends StatelessWidget {
  final String _appBarTitle;

  const StatelessWidgetExemplo(this._appBarTitle, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_appBarTitle),
        backgroundColor: Colors.blueAccent,
      ),
      body: const Center(
        child: Text(
          'Macoratti .net',
          style: TextStyle(fontSize: 22, color: Colors.black87),
        ),
      ),
    );
  }
}