import 'package:flutter/material.dart';
import 'package:paxform_health/view/widgets/booking_row.dart';
import 'package:paxform_health/view/widgets/categories_widget.dart';
import 'package:paxform_health/view/widgets/doctor_carousel.dart';
import 'package:paxform_health/view/widgets/nearest_centers.dart';
import 'package:paxform_health/view/widgets/nearest_doctor.dart';
import 'package:paxform_health/view/widgets/searchfield_widget.dart';
import 'package:paxform_health/view/widgets/text_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isAtBottom = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final maxScroll = _scrollController.position.maxScrollExtent;
    final current = _scrollController.offset;

    if (current >= maxScroll - 20) {
      // near bottom
      if (!_isAtBottom) {
        setState(() => _isAtBottom = true);
      }
    } else {
      if (_isAtBottom) {
        setState(() => _isAtBottom = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0A61B4),
      body: SingleChildScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            const SizedBox(height: 80),
            AppText(
              text: "Medical Center",
              size: 24,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
            const SizedBox(height: 16),

            // The white rounded container that changes shape
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: _isAtBottom
                    ? BorderRadius.circular(24) // fully rounded
                    : const BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
              ),
              child: const _BottomSheetContent(),
            ),

            // Footer section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 24),
              color: const Color(0xff0A61B4),
              child: Column(
                children: const [
                  Icon(Icons.local_hospital, color: Colors.white, size: 40),
                  SizedBox(height: 12),
                  Text(
                    "Paxform Health © 2025",
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Empowering better care, every day.",
                    style: TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomSheetContent extends StatelessWidget {
  const _BottomSheetContent();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          // Handle
          Center(
            child: Container(
              width: 50,
              height: 5,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),

          // Search Row
          Row(
            children: [
              const Expanded(child: SearchFieldWidget()),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.image, color: Colors.blue),
                onPressed: () {},
              ),
            ],
          ),

          const SizedBox(height: 24),

          // List of Doctors
          const DoctorScheduleCarousel(),

          // Booking Buttons
          const BookingOptionsRow(),

          // Categories Section
          const CategoriesSection(),
          const SizedBox(height: 24),

          // Nearest Doctor
          const NearestDoctorSection(),

          // Nearest Centers
          const NearestMedicalCenterSection(),
        ],
      ),
    );
  }
}
