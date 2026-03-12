import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sinport_app/core/constant/app_colors.dart';

class ServiceButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color bgColor;
  final Color iconColor;
  final Color textColor;
  final double? width;
  final double height;
  final VoidCallback? onTap;
  final bool showArrow;

  const ServiceButton({
    super.key,
    required this.label,
    required this.icon,
    this.bgColor = AppColors.surfaceLight,
    this.iconColor = AppColors.textPrimary,
    this.textColor = AppColors.textPrimary,
    this.width,
    this.height = 100,
    this.onTap,
    this.showArrow = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(16),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: iconColor == AppColors.textOnYellow
                        ? AppColors.textOnYellow.withOpacity(0.15)
                        : Colors.black.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: textColor == AppColors.textOnYellow
                        ? AppColors.textOnYellow
                        : Colors.white,
                    size: 20,
                  ),
                ),
                Text(
                  label,
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                    height: 1.2,
                  ),
                  maxLines: 2,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
