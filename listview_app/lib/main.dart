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
      home: const ListViewExemplo(),
    );
  }
}

class ListViewExemplo extends StatelessWidget {
  const ListViewExemplo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exemplo de ListView'),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.flash_on, color: Colors.amber),
            title: Text('Flutter'),
            subtitle: Text('Tudo é um widget'),
            trailing: Icon(Icons.keyboard_arrow_right),
          ),
          Divider(), // linha separadora
          ListTile(
            leading: Icon(Icons.mood, color: Colors.green),
            title: Text('Dart'),
            subtitle: Text('É fácil'),
            trailing: Icon(Icons.keyboard_arrow_right),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.whatshot, color: Colors.red),
            title: Text('Firebase'),
            subtitle: Text('Combina com Flutter'),
            trailing: Icon(Icons.keyboard_arrow_right),
          ),
        ],
      ),
    );
  }
}