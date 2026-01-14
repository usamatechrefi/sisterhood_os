import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../data/models/ride_option_model.dart';
import 'ride_booking_screen.dart';

/// Ride Location Selection Screen
///
/// Allows user to enter Current Location and Destination
/// and select from Past Destinations.
class RideLocationScreen extends StatefulWidget {
  final RideOption? selectedRide; // Optional: Pass selected ride type

  const RideLocationScreen({
    super.key, 
    this.selectedRide,
  });

  @override
  State<RideLocationScreen> createState() => _RideLocationScreenState();
}

class _RideLocationScreenState extends State<RideLocationScreen> {
  final _currentLocationController = TextEditingController();
  final _destinationController = TextEditingController();

  // Mock Data for Past Destinations
  final List<String> _pastDestinations = [
    'DHA Phase 6, Lahore Pakistan',
    'DHA Phase 5, Lahore Pakistan',
    'DHA Phase 4, Lahore Pakistan',
    'Gulberg III, Lahore Pakistan',
    'Johar Town, Lahore Pakistan',
  ];

  @override
  void dispose() {
    _currentLocationController.dispose();
    _destinationController.dispose();
    super.dispose();
  }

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
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Location Inputs
              // Stacked vertically for mobile, adhering to the visual style of the web design
              // (Rounded light purple backgrounds)
              _buildLocationInput(
                controller: _currentLocationController,
                placeholder: 'Current location',
                icon: Icons.my_location,
              ),
              
              const SizedBox(height: 16),
              
              _buildLocationInput(
                controller: _destinationController,
                placeholder: 'Destination',
                icon: Icons.location_on,
              ),

              const SizedBox(height: 32),

              // Past Destinations Header
              Text(
                'Past Destinations',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepPurple,
                ),
              ),

              const SizedBox(height: 16),

              // Past Destinations List
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _pastDestinations.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return _buildDestinationTile(_pastDestinations[index]);
                },
              ),
              
              const SizedBox(height: 32),
              
              // Proceed Button (Optional, but good for UX)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_destinationController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please select a destination')),
                      );
                      return;
                    }
                    // Navigate to Booking Confirmation
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RideBookingScreen(
                          selectedRide: widget.selectedRide,
                          destination: _destinationController.text,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 2,
                  ),
                  child: Text(
                    'Confirm Location',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ), 
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLocationInput({
    required TextEditingController controller,
    required String placeholder,
    required IconData icon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEBE3F0), // Light purple inputs
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, 2),
            blurRadius: 4,
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: placeholder,
          hintStyle: GoogleFonts.poppins(
            color: Colors.black54,
            fontSize: 14,
          ),
          prefixIcon: Icon(
            icon,
            color: AppColors.deepPurple.withOpacity(0.7),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
        style: GoogleFonts.poppins(
          color: Colors.black87,
          fontSize: 15,
        ),
      ),
    );
  }

  Widget _buildDestinationTile(String address) {
    return InkWell(
      onTap: () {
        setState(() {
          _destinationController.text = address;
        });
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        decoration: BoxDecoration(
          color: const Color(0xFFF3E5F5), // Lighter purple for list items
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          address,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            color: AppColors.textDark.withOpacity(0.6),
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
