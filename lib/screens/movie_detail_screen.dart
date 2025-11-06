import 'package:flutter/material.dart';
import '../models/movie.dart';

class MovieDetailScreen extends StatelessWidget {
  final Movie movie;

  const MovieDetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F5),
      body: Stack(
        children: [
          // Imagen de fondo (40% de la pantalla)
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.4,
            width: double.infinity,
            child: _buildImage(
              movie.imageUrl,
              fit: BoxFit.cover,
              errorIcon: Icons.movie,
              errorIconSize: 100,
            ),
          ),

          // Botón de regresar
          Positioned(
            top: 40,
            left: 16,
            child: MaterialButton(
              onPressed: () => Navigator.pop(context),
              color: Colors.pink[100],
              shape: const CircleBorder(),
              padding: const EdgeInsets.all(8),
              minWidth: 40,
              height: 40,
              child: const Icon(
                Icons.chevron_left,
                color: Colors.white,
                size: 28,
              ),
            ),
          ),

          // Contenido desplazable
          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.35),

                // Card de información
                Center(
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.9,
                    constraints: const BoxConstraints(maxWidth: 400),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Título y rating
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    movie.title,
                                    style: const TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  // Estrellas
                                  Row(
                                    children: List.generate(5, (index) {
                                      return Icon(
                                        index < movie.rating.floor()
                                            ? Icons.star
                                            : Icons.star_border,
                                        color: Colors.amber,
                                        size: 24,
                                      );
                                    }),
                                  ),
                                ],
                              ),
                            ),
                            // Certificado IMDb
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.orange,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                'IMDb',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Grid de información
                        Row(
                          children: [
                            Expanded(
                              child: _InfoItem(
                                label: 'Year',
                                value: '${movie.year}',
                              ),
                            ),
                            Expanded(
                              child: _InfoItem(
                                label: 'Type',
                                value: movie.type,
                                isHighlighted: true,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        Row(
                          children: [
                            Expanded(
                              child: _InfoItem(
                                label: 'Hour',
                                value: movie.duration,
                              ),
                            ),
                            Expanded(
                              child: _InfoItem(
                                label: 'Director',
                                value: movie.director,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 24),

                        // Plot Summary
                        const Text(
                          'Plot Summary',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          movie.plotSummary,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                            height: 1.5,
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Géneros
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: movie.genres.map((genre) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                genre,
                                style: TextStyle(
                                  color: Colors.grey[800],
                                  fontSize: 14,
                                ),
                              ),
                            );
                          }).toList(),
                        ),

                        const SizedBox(height: 24),

                        // Cast
                        const Text(
                          'Cast',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Lista de cast
                SizedBox(
                  height: 120,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(
                      horizontal: MediaQuery.of(context).size.width * 0.05,
                    ),
                    itemCount: movie.cast.length,
                    itemBuilder: (context, index) {
                      final castMember = movie.cast[index];
                      return Container(
                        width: 80,
                        margin: const EdgeInsets.only(right: 16),
                        child: Column(
                          children: [
                            Container(
                              width: 70,
                              height: 70,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 3,
                                ),
                              ),
                              child: ClipOval(
                                child: _buildImage(
                                  castMember.imageUrl,
                                  fit: BoxFit.cover,
                                  errorIcon: Icons.person,
                                  errorIconSize: 30,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              castMember.name,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[800],
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Método auxiliar para cargar imágenes desde assets o network
  Widget _buildImage(
    String imagePath, {
    BoxFit fit = BoxFit.cover,
    IconData errorIcon = Icons.image,
    double errorIconSize = 50,
  }) {
    // Si la ruta comienza con 'assets/', usa AssetImage
    if (imagePath.startsWith('assets/')) {
      return Image.asset(
        imagePath,
        fit: fit,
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
                  Icon(errorIcon, color: Colors.red, size: errorIconSize),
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
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
          return const SizedBox.shrink();
        },
      );
    }
  }
}

class _InfoItem extends StatelessWidget {
  final String label;
  final String value;
  final bool isHighlighted;

  const _InfoItem({
    required this.label,
    required this.value,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: isHighlighted
              ? const EdgeInsets.symmetric(horizontal: 8, vertical: 4)
              : null,
          decoration: isHighlighted
              ? BoxDecoration(
                  color: Colors.blueGrey[50],
                  borderRadius: BorderRadius.circular(6),
                )
              : null,
          child: Text(
            value,
            style: TextStyle(
              fontSize: 16,
              color: isHighlighted ? Colors.blueGrey[600] : Colors.grey[600],
              fontWeight: FontWeight.normal,
            ),
          ),
        ),
      ],
    );
  }
}
