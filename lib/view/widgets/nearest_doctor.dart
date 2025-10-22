import 'package:flutter/material.dart';

class NearestDoctorSection extends StatelessWidget {
  const NearestDoctorSection({super.key});

  @override
  Widget build(BuildContext context) {
    final doctors = [
      {
        'name': 'Clark Mark',
        'type': 'Dentist',
        'experience': '4 Years',
        'rating': 4.8,
        'reviews': 40,
        'liked': false,
        'image': 'https://cdn-icons-png.flaticon.com/512/387/387561.png',
        'hospital': 'Horizon Medical Center',
        'distance': '2km Away',
        'time': '10:30am - 05:00pm',
        'schedule': 'Tomorrow',
      },
      {
        'name': 'White Mond',
        'type': 'Neurologist',
        'experience': '15 Years',
        'rating': 4.9,
        'reviews': 440,
        'liked': true,
        'image': 'https://cdn-icons-png.flaticon.com/512/2922/2922510.png',
        'hospital': 'Horizon Medical Center',
        'distance': '2km Away',
        'time': '10:30am - 05:00pm',
        'schedule': 'Tomorrow',
      },
      {
        'name': 'Wilson Herwitz',
        'type': 'General Practitioner',
        'experience': '10 Years',
        'rating': 4.9,
        'reviews': 440,
        'liked': false,
        'image': 'https://cdn-icons-png.flaticon.com/512/921/921071.png',
        'hospital': 'Horizon Medical Center',
        'distance': '2km Away',
        'time': '10:30am - 05:00pm',
        'schedule': 'Tomorrow',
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
                'Nearest Doctors',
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

          // Doctor cards
          for (var doc in doctors) DoctorCard(doctor: doc),
        ],
      ),
    );
  }
}

class DoctorCard extends StatelessWidget {
  final Map<String, dynamic> doctor;
  const DoctorCard({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    final bool liked = doctor['liked'] ?? false;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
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
        children: [
          // Top Row - Doctor Info + Like Button
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Doctor Image
              CircleAvatar(
                radius: 28,
                backgroundImage: NetworkImage(doctor['image']),
              ),
              const SizedBox(width: 12),

              // Doctor Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctor['name'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${doctor['type']} • ${doctor['experience']}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.star,
                            size: 16, color: Colors.amber),
                        const SizedBox(width: 4),
                        Text(
                          '${doctor['rating']}',
                          style: const TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '(${doctor['reviews']} Reviews)',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Like Button
              Icon(
                liked ? Icons.favorite : Icons.favorite_border,
                color: liked ? Colors.red : Colors.grey,
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Schedule Row
          Row(
            children: [
              const Icon(Icons.calendar_today,
                  size: 16, color: Colors.blue),
              const SizedBox(width: 6),
              Text(
                doctor['schedule'],
                style: const TextStyle(fontSize: 13),
              ),
              const SizedBox(width: 16),
              const Icon(Icons.access_time, size: 16, color: Colors.blue),
              const SizedBox(width: 6),
              Text(
                doctor['time'],
                style: const TextStyle(fontSize: 13),
              ),
            ],
          ),

          const SizedBox(height: 12),
          const Divider(height: 1, color: Colors.grey),

          const SizedBox(height: 12),

          // Hospital Info Row
          Row(
            children: [
              const Icon(Icons.location_on_outlined,
                  size: 20, color: Colors.blue),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  doctor['hospital'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                doctor['distance'],
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
