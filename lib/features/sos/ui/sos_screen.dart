import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';

class SosScreen extends StatelessWidget {
  const SosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF9FD), // Very light purple tint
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 28.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Headings
            Text(
              'Your safety, one button away.',
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF880E4F),
                height: 1.2,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Feel unsafe? Tap SOS — sisterhood support activated.',
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: const Color(0xFF8E24AA),
                fontWeight: FontWeight.w400,
                height: 1.4,
              ),
            ),

            const SizedBox(height: 32),

            // Request Section
            Text(
              'Request',
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF880E4F),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              height: 140,
              decoration: BoxDecoration(
                color: const Color(0xFFF3E5F5), // Light purple
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: TextField(
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                decoration: InputDecoration(
                  hintText: 'Tell Us what you need',
                  hintStyle: GoogleFonts.poppins(
                    color: const Color(0xFF8E24AA).withOpacity(0.5),
                    fontSize: 14,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.all(20),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Send Button
            Align(
              alignment: Alignment.centerLeft,
              child: ElevatedButton(
                onPressed: () {
                   ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('SOS Request Sent Successfully!'),
                      backgroundColor: Color(0xFF880E4F),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF880E4F),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 2,
                ),
                child: Text(
                  'send',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            // Instant Call Section
            Text(
              'Instant Call',
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF880E4F),
              ),
            ),
            const SizedBox(height: 20),
            
            // Call Options Grid / Row
            Row(
              children: [
                Expanded(
                  child: _buildCallCard(
                    context,
                    'Police',
                    Icons.local_police_rounded,
                    const Color(0xFFE3F2FD), // Light blue tint
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _buildCallCard(
                    context,
                    'Ambulance',
                    Icons.medical_services_rounded,
                    const Color(0xFFFFF3E0), // Light orange tint
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 48),
            
            // Extra Safety Tip or Footer
            Center(
              child: Text(
                'Help is on the way. Stay calm.',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: const Color(0xFF8E24AA).withOpacity(0.6),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCallCard(BuildContext context, String label, IconData icon, Color bgColor) {
    return InkWell(
      onTap: () {
        // Implement dialer logic
      },
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 24),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Icon(icon, size: 36, color: const Color(0xFF880E4F)),
            ),
            const SizedBox(height: 16),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF880E4F),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
