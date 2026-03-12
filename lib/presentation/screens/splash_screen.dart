import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sinport_app/core/constant/app_colors.dart';
import 'main_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [
                  Color(0xFF1A1A2E),
                  Color(0xFF16213E),
                  Color(0xFF0D0D0D),
                ],
              ),
            ),
          ),

          Positioned(
            right: -80,
            top: 60,
            child: Transform.rotate(
              angle: -0.15,
              child: Icon(
                Icons.flight_rounded,
                size: 400,
                color: Colors.white.withOpacity(0.04),
              ),
            ),
          ),

          Positioned(
            left: 20,
            top: MediaQuery.of(context).size.height * 0.15,
            right: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _BigText('WELCOME'),
                _BigText('TO'),
                _BigText('SINGAPORE'),
                _BigText("'S CHANGI"),
                _BigText('AIRPORT'),
              ],
            ),
          ),

          Positioned(
            left: 20,
            top: MediaQuery.of(context).size.height * 0.10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.yellow,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'CHANGI AIRPORT',
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textOnYellow,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),

          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(
                24,
                28,
                24,
                MediaQuery.of(context).padding.bottom + 28,
              ),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'We are here to help you interact with all airport complexes and save your time',
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 24),
                  GestureDetector(
                    onTap: () => Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (_) => const MainScreen()),
                    ),
                    child: Container(
                      height: 56,
                      decoration: BoxDecoration(
                        color: AppColors.yellow,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Discover the airport',
                            style: GoogleFonts.spaceGrotesk(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textOnYellow,
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Icon(
                            Icons.north_east_rounded,
                            color: AppColors.textOnYellow,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BigText extends StatelessWidget {
  final String text;

  const _BigText(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.spaceGrotesk(
        fontSize: 44,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary.withOpacity(0.9),
        height: 1.0,
        letterSpacing: -1,
      ),
    );
  }
}
