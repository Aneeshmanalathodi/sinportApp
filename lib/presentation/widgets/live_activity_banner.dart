import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sinport_app/core/constant/app_colors.dart';

class LiveActivityBanner extends StatelessWidget {
  final String title;
  final String time;
  final String subtitle;
  final bool isRoute;

  const LiveActivityBanner({
    super.key,
    required this.title,
    required this.time,
    this.subtitle = '20 min left',
    this.isRoute = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF2A2A2A)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.yellow,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'CHANGI AIRPORT',
              style: GoogleFonts.spaceGrotesk(
                fontSize: 9,
                fontWeight: FontWeight.w800,
                color: AppColors.textOnYellow,
                letterSpacing: 1.2,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.yellow.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isRoute ? Icons.turn_left_rounded : Icons.flight_rounded,
                  color: AppColors.yellow,
                  size: 16,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                time,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: AppColors.yellow,
                ),
              ),
              const Spacer(),
              Text(
                subtitle,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}