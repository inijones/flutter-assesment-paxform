import 'package:flutter/material.dart';

class NearestMedicalCenterSection extends StatelessWidget {
  const NearestMedicalCenterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final centers = [
      {
        'name': 'Horizon Medical Center',
        'location': 'Los Angeles, CA',
        'rating': 4.8,
        'reviews': '+2K Reviews',
        'liked': true,
        'image':
            'https://images.unsplash.com/photo-1586773860418-d37222d8fce3?auto=format&fit=crop&w=800&q=80',
      },
      {
        'name': 'Sunrise Health Clinic',
        'location': 'New York, NY',
        'rating': 4.7,
        'reviews': '+1.5K Reviews',
        'liked': false,
        'image':
            'https://images.unsplash.com/photo-1586773860418-d37222d8fce3?auto=format&fit=crop&w=800&q=80',
      },
      {
        'name': 'CityCare Hospital',
        'location': 'Chicago, IL',
        'rating': 4.9,
        'reviews': '+3K Reviews',
        'liked': false,
        'image':
            'https://images.unsplash.com/photo-1586773860418-d37222d8fce3?auto=format&fit=crop&w=800&q=80',
      },
      {
        'name': 'WellLife Medical Center',
        'location': 'Dallas, TX',
        'rating': 4.8,
        'reviews': '+2K Reviews',
        'liked': true,
        'image':
            'https://images.unsplash.com/photo-1586773860418-d37222d8fce3?auto=format&fit=crop&w=800&q=80',
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Nearest Medical Center',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Row(
                children: const [
                  Text(
                    'See All',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.blue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward_ios, size: 14, color: Colors.blue),
                ],
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Horizontal scroll cards
          SizedBox(
            height: 270, // ✅ Slightly increased to avoid overflow
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: centers.length,
              itemBuilder: (context, index) {
                final center = centers[index];
                return MedicalCenterCard(center: center);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class MedicalCenterCard extends StatelessWidget {
  final Map<String, dynamic> center;
  const MedicalCenterCard({super.key, required this.center});

  @override
  Widget build(BuildContext context) {
    final bool liked = center['liked'] ?? false;

    return Container(
      width: 180,
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize:
            MainAxisSize.min, // ✅ Ensures it doesn’t expand past parent
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image with like icon overlay
          Stack(
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(16)),
                  child: Image.network(
                    center['image'],
                    height: 137,
                    width: 160,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  padding: const EdgeInsets.all(4),
                  child: Icon(
                    liked ? Icons.favorite : Icons.favorite_border,
                    color: liked ? Colors.red : Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),

          // Center info
          Expanded(
            // ✅ Added Expanded to handle vertical space properly
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween, // ✅ Spreads content evenly
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        center['name'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        center['location'],
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),

                  // Reviews and rating row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        center['reviews'],
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: Colors.black54,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            '${center['rating']}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(width: 3),
                          const Icon(Icons.star, color: Colors.amber, size: 16),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
