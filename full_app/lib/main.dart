import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Explore Mundo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final titleSection = _TitleSection();
    final buttonSection = const _ButtonRow();
    final textSection = _TextSection();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore Mundo'),
        actions: [
          IconButton(
            tooltip: 'Sobre nós',
            icon: const Icon(Icons.info_outline),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AboutPage()),
            ),
          ),
        ],
      ),
      body: ListView(
        children: [
          const _BannerCarousel(),

          // Pesquisa rápida
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Busque destinos ou pacotes...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onSubmitted: (q) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ResultsPage(query: q),
                  ),
                );
              },
            ),
          ),

          // Imagem principal (online)
          const _NetworkImage(
            url: 'https://images.unsplash.com/photo-1501785888041-af3ef285b470',
            width: 600,
            height: 240,
            fit: BoxFit.cover,
          ),

          // Seções do roteiro
          titleSection,
          buttonSection,
          textSection,

          const SizedBox(height: 8),

          // Seção de destinos
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'Destinos populares',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          const _DestinationsSection(),
          const SizedBox(height: 24),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(icon: Icon(Icons.explore), label: 'Destinos'),
          NavigationDestination(icon: Icon(Icons.local_offer), label: 'Pacotes'),
          NavigationDestination(icon: Icon(Icons.support_agent), label: 'Contato'),
        ],
        onDestinationSelected: (i) {
          if (i == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ContactPage()),
            );
          }
        },
      ),
    );
  }
}

/// Imagem de rede com loading/error handlers
class _NetworkImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit? fit;
  const _NetworkImage({
    required this.url,
    this.width,
    this.height,
    this.fit,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return SizedBox(
          width: width,
          height: height,
          child: const Center(child: CircularProgressIndicator()),
        );
      },
      errorBuilder: (context, error, stack) {
        return SizedBox(
          width: width,
          height: height,
          child: const Center(child: Icon(Icons.broken_image)),
        );
      },
    );
  }
}

// ----------------------------
// Seção de Título (Passo 5)
// ----------------------------
class _TitleSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: const Text(
                    'Oeschinen Lake Campground',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  'Kandersteg, Switzerland',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          Icon(Icons.star, color: Colors.red[500]),
          const SizedBox(width: 4),
          const Text('41'),
        ],
      ),
    );
  }
}

// ----------------------------
// Seção de Botões (Passo 6)
// ----------------------------
class _ButtonRow extends StatelessWidget {
  const _ButtonRow({super.key});

  Column _buildButtonColumn(Color color, IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        Container(
          margin: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildButtonColumn(color, Icons.call, 'CALL'),
        _buildButtonColumn(color, Icons.near_me, 'ROUTE'),
        _buildButtonColumn(color, Icons.share, 'SHARE'),
      ],
    );
  }
}

// ----------------------------
// Seção de Texto (Passo 7)
// ----------------------------
class _TextSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: const Text(
        'O Lago Oeschinen fica aos pés do Blüemlisalp nos Alpes Berneses.\n'
        'Situado a 1.578 metros acima do nível do mar, é um dos lagos alpinos mais amplos. '
        'Um passeio de teleférico a partir de Kandersteg, seguido por meia hora de caminhada por pastagens '
        'e floresta de pinheiros, leva você ao lago, que aquece até 20°C no verão. As atividades aqui incluem '
        'remo e tobogã de verão.',
        softWrap: true,
      ),
    );
  }
}

// ----------------------------
// Banner de Destaque (slideshow)
// ----------------------------
class _BannerCarousel extends StatefulWidget {
  const _BannerCarousel({super.key});
  @override
  State<_BannerCarousel> createState() => _BannerCarouselState();
}

class _BannerCarouselState extends State<_BannerCarousel> {
  final _controller = PageController(viewportFraction: 1);
  int _current = 0;

  final _banners = const [
    'https://images.unsplash.com/photo-1507525428034-b723cf961d3e',
    'https://images.unsplash.com/photo-1519817914152-22d216bb9170',
    'https://images.unsplash.com/photo-1506744038136-46273834b3fb',
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 180,
          child: PageView.builder(
            controller: _controller,
            onPageChanged: (i) => setState(() => _current = i),
            itemCount: _banners.length,
            itemBuilder: (_, i) => ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
              child: _NetworkImage(
                url: _banners[i],
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_banners.length, (i) {
            final isActive = i == _current;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: isActive ? 18 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: isActive
                    ? Theme.of(context).colorScheme.primary
                    : Colors.grey.shade400,
                borderRadius: BorderRadius.circular(8),
              ),
            );
          }),
        ),
      ],
    );
  }
}

// ----------------------------
// Seção de Destinos (cards + rating)
// ----------------------------
class _DestinationsSection extends StatelessWidget {
  const _DestinationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      const Destination(
        title: 'Ilhas Phi Phi',
        location: 'Tailândia',
        imageUrl: 'https://images.unsplash.com/photo-1549880338-65ddcdfd017b',
        rating: 4.8,
        reviews: 132,
      ),
      const Destination(
        title: 'Cusco & Machu Picchu',
        location: 'Peru',
        imageUrl: 'https://images.unsplash.com/photo-1508261303786-0e6b0d4a9d76',
        rating: 4.9,
        reviews: 281,
      ),
      const Destination(
        title: 'Gramado',
        location: 'Brasil',
        imageUrl: 'https://images.unsplash.com/photo-1526483360412-f4dbaf036963',
        rating: 4.6,
        reviews: 89,
      ),
    ];

    return SizedBox(
      height: 240,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (_, i) => DestinationCard(item: items[i]),
      ),
    );
  }
}

class Destination {
  final String title;
  final String location;
  final String imageUrl;
  final double rating;
  final int reviews;
  const Destination({
    required this.title,
    required this.location,
    required this.imageUrl,
    required this.rating,
    required this.reviews,
  });
}

class DestinationCard extends StatelessWidget {
  final Destination item;
  const DestinationCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DestinationDetailsPage(item: item),
        ),
      ),
      child: SizedBox(
        width: 200,
        child: Card(
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _NetworkImage(
                url: item.imageUrl,
                height: 120,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.place, size: 16, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(item.location, style: const TextStyle(color: Colors.grey)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _StarRating(rating: item.rating),
                    Text('${item.rating.toStringAsFixed(1)} • ${item.reviews} avaliações'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StarRating extends StatelessWidget {
  final double rating; // 0.0 a 5.0
  const _StarRating({required this.rating});

  @override
  Widget build(BuildContext context) {
    const total = 5;
    final full = rating.floor();
    final hasHalf = (rating - full) >= 0.5;
    return Row(
      children: List.generate(total, (index) {
        if (index < full) {
          return const Icon(Icons.star, size: 16, color: Colors.amber);
        } else if (index == full && hasHalf) {
          return const Icon(Icons.star_half, size: 16, color: Colors.amber);
        } else {
          return const Icon(Icons.star_border, size: 16, color: Colors.amber);
        }
      }),
    );
  }
}

// ----------------------------
// Páginas auxiliares
// ----------------------------
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sobre a Explore Mundo')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Text(
            'A Explore Mundo oferece experiências inesquecíveis com pacotes personalizados, '
            'suporte especializado e os melhores destinos ao redor do mundo.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contato')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Fale com a nossa equipe', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            const Text('Email: contato@exploremundo.com'),
            const Text('Telefone: +55 (21) 99999-9999'),
            const SizedBox(height: 24),
            const Text('Em breve: chat e suporte 24/7 diretamente no app!'),
          ],
        ),
      ),
    );
  }
}

class ResultsPage extends StatelessWidget {
  final String query;
  const ResultsPage({super.key, required this.query});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resultados da busca')),
      body: Center(
        child: Text('Você pesquisou: "$query"'),
      ),
    );
  }
}

class DestinationDetailsPage extends StatelessWidget {
  final Destination item;
  const DestinationDetailsPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.title)),
      body: ListView(
        children: [
          _NetworkImage(url: item.imageUrl, height: 220, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title, style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.place, size: 18),
                    const SizedBox(width: 6),
                    Text(item.location),
                  ],
                ),
                const SizedBox(height: 12),
                _StarRating(rating: item.rating),
                Text('${item.rating.toStringAsFixed(1)} • ${item.reviews} avaliações'),
                const SizedBox(height: 16),
                const Text(
                  'Descrição do destino: personalize com informações reais do pacote, '
                  'o que fazer no local, melhor época para visitar e dicas de viagem.',
                ),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.shopping_cart_checkout),
                  label: const Text('Reservar agora'),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
