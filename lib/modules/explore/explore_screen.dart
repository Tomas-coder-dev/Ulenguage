import 'package:flutter/material.dart';
import 'widgets/search_bar.dart' as custom;
import 'widgets/place_card.dart';
import 'widgets/cultural_info_card.dart';
import 'widgets/route_card.dart';
import 'widgets/site_nearby_card.dart';
import 'place_detail_screen.dart';
import 'place_map_screen.dart';
import '../../core/colors.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _search = "";

  final List<Map<String, dynamic>> places = [
    {
      'name': 'Cusco',
      'description':
          'Capital histórica del Imperio Inca y Patrimonio de la Humanidad.',
      'image': 'assets/cusco.jpg',
    },
    {
      'name': 'Machu Picchu',
      'description': 'Ciudadela Inca famosa en el mundo.',
      'image': 'assets/machu_picchu.jpg',
    },
    {
      'name': 'Valle Sagrado',
      'description': 'Valles y pueblos llenos de cultura viva.',
      'image': 'assets/valle_sagrado.jpg',
    },
  ];

  final List<Map<String, String>> culturalInfos = [
    {
      'title': 'Fiesta del Sol',
      'subtitle':
          'El Inti Raymi, la celebración más importante del calendario inca.',
      'image': 'assets/inti_raymi.jpg',
    },
    {
      'title': 'Tejidos Andinos',
      'subtitle': 'Arte ancestral y simbología en cada hilo.',
      'image': 'assets/tejidos.jpg',
    },
  ];

  final List<Map<String, String>> routes = [
    {
      'title': 'Ruta Qhapaq Ñan',
      'subtitle': 'Camino ancestral de los Andes.',
      'image': 'assets/qhapaq_nan.jpg',
    },
  ];

  final List<Map<String, String>> sitesNearby = [
    {
      'name': 'Sacsayhuamán',
      'distance': '2 km',
      'image': 'assets/sacsayhuaman.jpg',
    },
    {
      'name': 'Tambomachay',
      'distance': '4 km',
      'image': 'assets/tambomachay.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredPlaces = places.where((place) {
      return _search.isEmpty ||
          place['name'].toLowerCase().contains(_search.toLowerCase()) ||
          place['description'].toLowerCase().contains(_search.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text('Explorar'),
        actions: [
          IconButton(
            icon: const Icon(Icons.map, color: AppColors.primary),
            tooltip: 'Ver mapa',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const PlaceMapScreen()),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          custom.SearchBar(onChanged: (v) => setState(() => _search = v)),
          const SizedBox(height: 18),

          // Sitios cercanos (simulado)
          if (sitesNearby.isNotEmpty) ...[
            const Text(
              "Sitios cercanos",
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 135,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: sitesNearby.length,
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemBuilder: (context, i) => SiteNearbyCard(
                  name: sitesNearby[i]['name']!,
                  distance: sitesNearby[i]['distance']!,
                  imageAsset: sitesNearby[i]['image']!,
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],

          // Lugares destacados
          if (filteredPlaces.isNotEmpty) ...[
            const Text(
              "Lugares destacados",
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 10),
            ...filteredPlaces.map(
              (place) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: PlaceCard(
                  name: place['name'],
                  description: place['description'],
                  imageAsset: place['image'],
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => PlaceDetailScreen(
                          name: place['name'],
                          description: place['description'],
                          imageAsset: place['image'],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],

          // Info cultural
          if (culturalInfos.isNotEmpty) ...[
            const SizedBox(height: 18),
            const Text(
              "Cultura viva",
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 10),
            ...culturalInfos.map(
              (info) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: CulturalInfoCard(
                  title: info['title']!,
                  subtitle: info['subtitle']!,
                  imageAsset: info['image']!,
                ),
              ),
            ),
          ],

          // Rutas sugeridas
          if (routes.isNotEmpty) ...[
            const SizedBox(height: 18),
            const Text(
              "Rutas sugeridas",
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 10),
            ...routes.map(
              (route) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: RouteCard(
                  title: route['title']!,
                  subtitle: route['subtitle']!,
                  imageAsset: route['image']!,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
