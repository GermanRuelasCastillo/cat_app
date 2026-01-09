import 'package:cat_app/domain/entities/cat_breed.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class BreedDetailPage extends StatelessWidget {
  final CatBreed breed;

  const BreedDetailPage({super.key, required this.breed});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Fixed header with image
          _buildFixedHeader(context),
          // Scrollable content
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (breed.description != null) ...[
                      _buildSectionTitle(context, 'Description'),
                      const SizedBox(height: 8),
                      Text(
                        breed.description!,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.5,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                    _buildInfoRow(
                      context,
                      'Origin',
                      breed.origin ?? 'Unknown',
                      Icons.flag,
                    ),
                    _buildInfoRow(
                      context,
                      'Intelligence',
                      _getRatingText(breed.intelligence),
                      Icons.psychology,
                    ),
                    if (breed.temperament != null)
                      _buildInfoRow(
                        context,
                        'Temperament',
                        breed.temperament!,
                        Icons.favorite,
                      ),
                    if (breed.lifeSpan != null)
                      _buildInfoRow(
                        context,
                        'Life Span',
                        '${breed.lifeSpan} years',
                        Icons.calendar_today,
                      ),
                    if (breed.weight != null)
                      _buildInfoRow(
                        context,
                        'Weight',
                        '${breed.weight!.metric} kg',
                        Icons.monitor_weight,
                      ),
                    const SizedBox(height: 24),
                    _buildSectionTitle(context, 'Characteristics'),
                    const SizedBox(height: 16),
                    _buildCharacteristicRow('Adaptability', breed.adaptability),
                    _buildCharacteristicRow(
                      'Affection Level',
                      breed.affectionLevel,
                    ),
                    _buildCharacteristicRow(
                      'Child Friendly',
                      breed.childFriendly,
                    ),
                    _buildCharacteristicRow('Dog Friendly', breed.dogFriendly),
                    _buildCharacteristicRow('Energy Level', breed.energyLevel),
                    _buildCharacteristicRow('Grooming', breed.grooming),
                    _buildCharacteristicRow('Health Issues', breed.healthIssues),
                    _buildCharacteristicRow(
                      'Shedding Level',
                      breed.sheddingLevel,
                    ),
                    _buildCharacteristicRow('Social Needs', breed.socialNeeds),
                    _buildCharacteristicRow(
                      'Stranger Friendly',
                      breed.strangerFriendly,
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFixedHeader(BuildContext context) {
    return SizedBox(
      height: 300,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Image
          breed.imageUrl != null
              ? CachedNetworkImage(
                  imageUrl: breed.imageUrl!,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: Colors.grey[300],
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: Colors.grey[300],
                    child: const Center(
                      child: Icon(Icons.pets, size: 80, color: Colors.grey),
                    ),
                  ),
                )
              : Container(
                  color: Colors.grey[300],
                  child: const Center(
                    child: Icon(Icons.pets, size: 80, color: Colors.grey),
                  ),
                ),
          // Gradient overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.4),
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.6),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),
          // Back button and title
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Back button
                Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Material(
                      color: Colors.black.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        onTap: () => Navigator.pop(context),
                        borderRadius: BorderRadius.circular(12),
                        child: const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                // Breed name
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    breed.name,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          offset: Offset(0, 2),
                          blurRadius: 8.0,
                          color: Colors.black87,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
        fontWeight: FontWeight.bold,
        color: const Color(0xFF2C3E50),
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: const Color(0xFF2C3E50)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(fontSize: 16, color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCharacteristicRow(String label, int? value) {
    if (value == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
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
          const SizedBox(height: 8),
          Row(
            children: List.generate(
              5,
              (index) => Padding(
                padding: const EdgeInsets.only(right: 4.0),
                child: Container(
                  width: 50,
                  height: 8,
                  decoration: BoxDecoration(
                    color: index < value
                        ? const Color(0xFF2C3E50)
                        : Colors.grey[300],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getRatingText(int? rating) {
    if (rating == null) return 'N/A';
    if (rating >= 4) return 'Very High';
    if (rating >= 3) return 'High';
    if (rating >= 2) return 'Medium';
    return 'Low';
  }
}
