import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const StackExamplesPage(),
    );
  }
}

class StackExamplesPage extends StatelessWidget {
  const StackExamplesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exemplos com Stack')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionTitle('1) Stack com Containers (cores sobrepostas)'),
          SizedBox(height: 8),
          ColoredSquaresStack(),

          SizedBox(height: 24),
          SectionTitle('2) Texto sobre imagem (overlay com Positioned)'),
          SizedBox(height: 8),
          ImageWithTextOverlay(),

          SizedBox(height: 24),
          SectionTitle('3) Badge sobre ícone (canto superior direito)'),
          SizedBox(height: 8),
          IconWithBadge(),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.titleMedium,
    );
  }
}

/// Exemplo pedido na atividade: 3 containers empilhados.
class ColoredSquaresStack extends StatelessWidget {
  const ColoredSquaresStack({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          Container(width: 250, height: 250, color: Colors.blue),
          Container(width: 200, height: 200, color: Colors.red),
          Container(width: 150, height: 150, color: Colors.yellow),
        ],
      ),
    );
  }
}

/// Exemplo prático: texto sobre imagem com blur no rodapé para legibilidade.
class ImageWithTextOverlay extends StatelessWidget {
  const ImageWithTextOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        children: [
          // Você pode trocar por Image.asset('assets/minha_imagem.jpg')
          // (lembre de configurar em pubspec.yaml)
          Image.network(
            'https://picsum.photos/800/400',
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),
          // Gradiente sutil no rodapé para destacar o texto
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black54, Colors.transparent],
                ),
              ),
              child: const Text(
                'Texto sobre a imagem (overlay)',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  shadows: [Shadow(blurRadius: 2, color: Colors.black45)],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Exemplo comum: badge sobre ícone usando alignment + Positioned.
class IconWithBadge extends StatelessWidget {
  const IconWithBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const Icon(Icons.notifications, size: 48),
          Positioned(
            top: -4,
            right: -6,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const Text(
                '3',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          )
        ],
      ),
    );
  }
}