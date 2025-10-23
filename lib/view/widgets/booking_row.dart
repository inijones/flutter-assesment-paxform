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
              backgroundColor: Color(0xFFF9F5FF), // Light purple
              icon: "assets/icons/book_doc.png", // Replace with your icon
              title: 'Book Doctor Appointment',
              subtitle: 'Find and book your preferred doctor easily',
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: BookingCard(
              backgroundColor: Color(0xFFEDFCF2), // Light green
              icon: "assets/icons/book_hosp.png", // Replace with your icon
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
  final String icon;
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
          Image.asset(icon, height: 50, width: 50),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
