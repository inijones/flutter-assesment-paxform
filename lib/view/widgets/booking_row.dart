import 'package:flutter/material.dart';

class BookingOptionsRow extends StatelessWidget {
  const BookingOptionsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: const [
          Expanded(
            child: BookingCard(
              backgroundColor: Color(0xFFEDE7F6), // Light purple
              icon: Icons.local_hospital, // Replace with your icon
              title: 'Book Doctor Appointment',
              subtitle: 'Find and book your preferred doctor easily',
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: BookingCard(
              backgroundColor: Color(0xFFE8F5E9), // Light green
              icon: Icons.apartment, // Replace with your icon
              title: 'Book Hospital Appointment',
              subtitle: 'Reserve a slot at nearby hospitals',
            ),
          ),
        ],
      ),
    );
  }
}

class BookingCard extends StatelessWidget {
  final Color backgroundColor;
  final IconData icon;
  final String title;
  final String subtitle;

  const BookingCard({
    super.key,
    required this.backgroundColor,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 32, color: Colors.blue),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
