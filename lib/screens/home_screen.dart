import 'package:flutter/material.dart';
import '../models/movie.dart';
import 'movie_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Color selectedDayColor = const Color(0xFFEC0E53);

  int selectedDayIndex = 2; // Sat 17 está seleccionado

  final List<DayOption> days = [
    DayOption(day: 'Th', date: 15),
    DayOption(day: 'Fri', date: 16),
    DayOption(day: 'Sat', date: 17, isSelected: true),
    DayOption(day: 'Sun', date: 18),
    DayOption(day: 'Mon', date: 19),
    DayOption(day: 'Tue', date: 20),
  ];

  // Datos de ejemplo para las películas
  final List<Movie> topMovies = [
    Movie(
      id: '1',
      title: 'The Irishman',
      imageUrl: 'assets/images/movies/irlandes.jpg',
      rating: 4.5,
      year: 2019,
      type: 'Crime',
      duration: '3h 29min',
      director: 'Martin Scorsese',
      plotSummary:
          'An aging hitman recalls his time with the mob and the relationship he had with his mentor.',
      genres: ['Crime', 'Drama'],
      cast: [],
    ),
    Movie(
      id: '2',
      title: 'Her',
      imageUrl: 'assets/images/movies/her.jpg',
      rating: 4.0,
      year: 2013,
      type: 'Drama',
      duration: '2h 6min',
      director: 'Spike Jonze',
      plotSummary:
          'In a near future, a lonely writer develops an unlikely relationship with an operating system designed to meet his every need.',
      genres: ['Drama', 'Romance', 'Thriller', 'Sci-Fi'],
      cast: [
        CastMember(
          name: 'Joaquin Phoenix',
          imageUrl: 'assets/images/cast/cast.jpg',
        ),
        CastMember(
          name: 'Spike Jonze',
          imageUrl: 'assets/images/cast/cast2.jpg',
        ),
        CastMember(
          name: 'Scarlett Johansson',
          imageUrl: 'assets/images/cast/cast3.jpg',
        ),
        CastMember(
          name: 'Rooney Mara',
          imageUrl: 'assets/images/cast/cast4.jpg',
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Barra de búsqueda
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 16),
                    Text(
                      'Search',
                      style: TextStyle(color: Colors.grey[600], fontSize: 16),
                    ),
                    const Spacer(),
                    Icon(Icons.search, color: selectedDayColor, size: 24),
                    const SizedBox(width: 16),
                  ],
                ),
              ),
            ),

            // Título "Explore Top Movies"
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Explore',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[600],
                    ),
                  ),
                  Text(
                    'Top Movies',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Selector de días
            SizedBox(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: days.length,
                itemBuilder: (context, index) {
                  final day = days[index];
                  final isSelected = index == selectedDayIndex;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedDayIndex = index;
                      });
                    },
                    child: Container(
                      width: 60,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: isSelected ? selectedDayColor : Colors.grey[200],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            day.day,
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : Colors.grey[700],
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${day.date}',
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : Colors.grey[700],
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // Películas destacadas
            SizedBox(
              height: 350,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: topMovies.length,
                itemBuilder: (context, index) {
                  final movie = topMovies[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MovieDetailScreen(movie: movie),
                        ),
                      );
                    },
                    child: Container(
                      width: 280,
                      margin: const EdgeInsets.only(right: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: _buildImage(movie.imageUrl),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // Título "Trailers"
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Trailers',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Miniaturas de trailers
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: 3,
                itemBuilder: (context, index) {
                  final trailerPaths = [
                    'assets/images/trailers/trailer1.jpg',
                    'assets/images/trailers/trailer2.jpg',
                    'assets/images/trailers/trailer3.jpg',
                  ];
                  return Container(
                    width: 180,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: _buildImage(trailerPaths[index]),
                        ),
                        Positioned(
                          top: 8,
                          left: 8,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.6),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.play_arrow,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Método auxiliar para cargar imágenes desde assets o network
  Widget _buildImage(String imagePath) {
    // Si la ruta comienza con 'assets/', usa AssetImage
    if (imagePath.startsWith('assets/')) {
      return Image.asset(
        imagePath,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (context, error, stackTrace) {
          // Debug: mostrar el error para diagnosticar
          debugPrint('Error cargando imagen: $imagePath');
          debugPrint('Error: $error');
          return Container(
            color: Colors.grey[200],
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, color: Colors.red, size: 30),
                  const SizedBox(height: 8),
                  Text(
                    'Error\n$imagePath',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 10, color: Colors.red),
                  ),
                ],
              ),
            ),
          );
        },
      );
    } else {
      // Si no, usa Image.network (para compatibilidad con URLs)
      return Image.network(
        imagePath,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (context, error, stackTrace) {
          return const SizedBox.shrink();
        },
      );
    }
  }
}
