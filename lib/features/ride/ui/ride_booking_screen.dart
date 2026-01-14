import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/config/app_routes.dart';
import '../data/models/ride_option_model.dart';

/// Ride Booking Confirmation Screen
///
/// Displays route details, map visualization, estimated fare/time,
/// and allows the user to confirm the booking.
class RideBookingScreen extends StatelessWidget {
  final RideOption? selectedRide;
  final String destination;

  const RideBookingScreen({
    super.key,
    this.selectedRide,
    this.destination = 'DHA Phase 6', // Default/Mock destination
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF9FD), // Light purple background
      appBar: AppBar(
        title: Text(
          'Sisterhood OS',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        backgroundColor: AppColors.deepPurple,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Top Location Bar
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),
                color: const Color(0xFFEBE3F0), // Light bar background
                alignment: Alignment.center,
                child: Text(
                  '$destination - 30mins', // Mock data
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              // Map Placeholder
              Container(
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://maps.googleapis.com/maps/api/staticmap?center=31.4746,74.4174&zoom=14&size=600x300&maptype=roadmap&sensor=false',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    // Mock Route Markers
                    const Center(
                      child: Icon(Icons.circle_outlined, size: 100, color: Colors.blueAccent), // Very rough mock of route path
                    ),
                    Center(
                      child: Icon(Icons.location_on, size: 40, color: AppColors.deepPurple),
                    ),
                  ],
                ),
              ),

              // Booking Details Card
              Container(
                padding: const EdgeInsets.all(20),
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFFFAF9FD),
                ),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Ride Image
                        Container(
                          width: 80,
                          height: 80,
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: selectedRide?.backgroundColor ?? const Color(0xFFFCE4EC),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: selectedRide != null
                              ? Image.asset(
                                  selectedRide!.iconAsset,
                                  fit: BoxFit.contain,
                                  errorBuilder: (c, e, s) => Icon(Icons.directions_car, color: AppColors.purple),
                                )
                              : const Icon(Icons.directions_car, size: 40, color: AppColors.purple),
                        ),
                        
                        const SizedBox(width: 16),
                        
                        // Driver & Price Info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Asma Khan', // Mock Driver Name
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.deepPurple,
                                ),
                              ),
                              Text(
                                '500RS', // Mock Price
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 12),
                              // Book Button (aligned left as per design grouping)
                              SizedBox(
                                width: 140, // Fixed width button
                                child: ElevatedButton(
                                  onPressed: () async {
                                    final success = await Navigator.pushNamed(context, AppRoutes.signup);
                                    if (success == true && context.mounted) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text('Booking Confirmed!', style: GoogleFonts.poppins())),
                                      );
                                      Navigator.popUntil(context, (route) => route.isFirst);
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.deepPurple,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(vertical: 10),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                  child: Text(
                                    'Book Now',
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Distance & Time Info
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '11 KM',
                              style: GoogleFonts.poppins(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.deepPurple,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Arrival time : 3:30pm',
                              style: GoogleFonts.poppins(
                                fontSize: 13, // Smaller to fit
                                fontWeight: FontWeight.w600,
                                color: AppColors.deepPurple,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
