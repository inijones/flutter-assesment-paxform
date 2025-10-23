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
            const SizedBox(height: 24),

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
              padding: const EdgeInsets.symmetric(vertical: 40),
              color: const Color(0xff0A61B4),
              child: Column(
                children: [
                  Image.asset(
                    "assets/icons/shield_image.png",
                    height: 70,
                    width: 70,
                  ),
                  SizedBox(height: 12),
                  SizedBox(
                    width: 300,
                    child: Text(
                      "Information shared via forms is encrypted and can only be viewed by those you share it with.",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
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
              const SizedBox(width: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: InkWell(
                  child: Image.asset(
                    "assets/icons/map.png",
                    height: 24,
                    width: 24,
                  ),
                  onTap: () {},
                ),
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
