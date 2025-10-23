import 'package:flutter/material.dart';

class DoctorScheduleCarousel extends StatefulWidget {
  const DoctorScheduleCarousel({super.key});

  @override
  State<DoctorScheduleCarousel> createState() => _DoctorScheduleCarouselState();
}

class _DoctorScheduleCarouselState extends State<DoctorScheduleCarousel> {
  final PageController _pageController = PageController(viewportFraction: 0.9);
  int _currentPage = 0;

  final List<Map<String, String>> doctors = [
    {
      'name': 'Dr. Jason Smith',
      'date': '12 October 2021',
      'time': '08:00 AM - 10:00 AM',
      'image': 'assets/images/doctor_image.png',
    },
    {
      'name': 'Dr. Emily Johnson',
      'date': '13 October 2021',
      'time': '09:00 AM - 11:00 AM',
      'image': 'assets/images/doctor_image.png',
    },
    {
      'name': 'Dr. Daniel Brown',
      'date': '14 October 2021',
      'time': '10:00 AM - 12:00 PM',
      'image': 'assets/images/doctor_image.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ✅ Fixed: Give PageView a defined height
          SizedBox(
            height: 180, // Adjust height as needed
            child: PageView.builder(
              controller: _pageController,
              itemCount: doctors.length,
              onPageChanged: (index) {
                setState(() => _currentPage = index);
              },
              itemBuilder: (context, index) {
                final doctor = doctors[index];
                return DoctorCard(
                  name: doctor['name']!,
                  date: doctor['date']!,
                  time: doctor['time']!,
                  imageUrl: doctor['image']!,
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          // Sliding indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              doctors.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: _currentPage == index ? 16 : 8,
                height: 3,
                decoration: BoxDecoration(
                  color: _currentPage == index
                      ? Color(0xff0099FF)
                      : Colors.grey.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DoctorCard extends StatelessWidget {
  final String name;
  final String date;
  final String time;
  final String imageUrl;

  const DoctorCard({
    super.key,
    required this.name,
    required this.date,
    required this.time,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xff0099FF),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row: Doctor info
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundImage: AssetImage(imageUrl),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        "Dentist  ABC Medical Center",
                        style: TextStyle(fontSize: 10, color: Colors.black54),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Bottom row: Date/Time + Send button
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_today,
                            size: 16,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            date,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(
                            Icons.access_time,
                            size: 16,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            time,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: Center(
                    child: SizedBox(
                      height: 26,
                      width: 26,
                      child: Image.asset("assets/icons/send.png"),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
