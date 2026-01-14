import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';

import '../data/models/ride_option_model.dart';
import 'ride_location_screen.dart';

/// Pick & Drop Screen
///
/// Features:
/// - "Where to" destination input
/// - Map placeholder visualization
/// - Ride selection grid (Car, Scooter, Rickshaw, Bike)
/// - "My Rides" navigation action
class PickDropScreen extends StatelessWidget {
  const PickDropScreen({super.key});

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
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: TextButton(
              onPressed: () {
                // Navigate to My Rides history or active rides
              },
              child: Text(
                'My Rides',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Headings
              Text(
                'Pick & drop made easy.',
                style: GoogleFonts.poppins(
                  fontSize: 24, // Slightly larger
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepPurple,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Share the ride. Split the fare.',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: AppColors.purple,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 24),

              // "Where to?" Input Field and Map Container
              Stack(
                children: [
                  // Map Background (Placeholder)
                  Container(
                    height: 220,
                    width: double.infinity,
                    margin: const EdgeInsets.only(top: 25), // Push down to let input float
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.purple.withOpacity(0.1)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                      image: const DecorationImage(
                        image: NetworkImage('https://maps.googleapis.com/maps/api/staticmap?center=31.5204,74.3587&zoom=13&size=600x300&maptype=roadmap&sensor=false'), 
                        fit: BoxFit.cover,
                        opacity: 0.9,
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.location_on,
                        size: 48,
                        color: Colors.redAccent,
                        shadows: [
                          Shadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Floating Input Field
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RideLocationScreen(),
                        ),
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEBE3F0), // Light inputs background
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Where to?',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              color: Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward,
                            color: Colors.black87,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // "Choose your ride" Label
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.deepPurple,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.deepPurple.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Text(
                  'Choose your ride',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Ride Options Grid
              _buildRideOptionsGrid(context),
              
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRideOptionsGrid(BuildContext context) {
    final rides = [
      RideOption(
        id: '1',
        name: 'Car',
        iconAsset: 'assets/images/car_pink.png', // User provided Beetle image
        backgroundColor: const Color(0xFFFCE4EC), // Pink-50
      ),
      RideOption(
        id: '2',
        name: 'Delivery',
        iconAsset: 'assets/images/scooter_pink.png', // User provided Delivery scooter
        backgroundColor: const Color(0xFFF3E5F5), // Purple-50
      ),
      RideOption(
        id: '3',
        name: 'Rickshaw',
        iconAsset: 'assets/images/rickshaw_pink.png', // User provided Rickshaw
        backgroundColor: const Color(0xFFF3E5F5),
      ),
      RideOption(
        id: '4',
        name: 'Bike',
        iconAsset: 'assets/images/bike_pink.png', // User provided Bike
        backgroundColor: const Color(0xFFFCE4EC),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.0, // Square cards
      ),
      itemCount: rides.length,
      itemBuilder: (context, index) {
        final ride = rides[index];
        return _buildRideCard(context, ride);
      },
    );
  }

  Widget _buildRideCard(BuildContext context, RideOption ride) {
    return Container(
      decoration: BoxDecoration(
        color: ride.backgroundColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            // Navigate to Location Selection with this ride
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => RideLocationScreen(selectedRide: ride),
              ),
            );
          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              children: [
                // Background Elements (Optional decorative circles if per design)
                Positioned(
                  right: -20,
                  top: -20,
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.3),
                    ),
                  ),
                ),
                
                // Image / Icon
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Center(
                    child: Image.asset(
                      ride.iconAsset,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        // Fallback to icon if asset not found
                        return _getPlaceholderIcon(ride.name);
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _getPlaceholderIcon(String name) {
    IconData iconData;
    switch (name) {
      case 'Car':
        iconData = Icons.directions_car;
        break;
      case 'Delivery':
        iconData = Icons.delivery_dining;
        break;
      case 'Rickshaw':
        iconData = Icons.electric_rickshaw;
        break;
      case 'Bike':
        iconData = Icons.two_wheeler;
        break;
      default:
        iconData = Icons.directions_car;
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        return Icon(
          iconData,
          size: constraints.maxHeight * 0.5,
          color: AppColors.purple.withOpacity(0.8),
        );
      },
    );
  }
}
