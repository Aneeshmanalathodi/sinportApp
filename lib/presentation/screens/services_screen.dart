import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sinport_app/core/constant/app_colors.dart';
import '../widgets/live_activity_banner.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  static const List<_ServiceItem> _items = [
    _ServiceItem(
      'Transfer',
      Icons.local_taxi_rounded,
      AppColors.yellow,
      AppColors.textOnYellow,
    ),
    _ServiceItem(
      'Tickets',
      Icons.confirmation_num_rounded,
      AppColors.ticketsBtn,
      Colors.white,
    ),
    _ServiceItem(
      'Car Rent',
      Icons.directions_car_rounded,
      AppColors.carRentBtn,
      Colors.white,
    ),
    _ServiceItem(
      'Luggage',
      Icons.luggage_rounded,
      AppColors.surfaceLight,
      Colors.white,
    ),
    _ServiceItem(
      'Lounge',
      Icons.airline_seat_recline_extra_rounded,
      AppColors.surfaceLight,
      Colors.white,
    ),
    _ServiceItem(
      'Sleep Pod',
      Icons.bed_rounded,
      AppColors.surfaceLight,
      Colors.white,
    ),
    _ServiceItem(
      'Dining',
      Icons.restaurant_rounded,
      AppColors.surfaceLight,
      Colors.white,
    ),
    _ServiceItem(
      'Shopping',
      Icons.shopping_bag_outlined,
      AppColors.surfaceLight,
      Colors.white,
    ),
    _ServiceItem(
      'SIM Cards',
      Icons.sim_card_rounded,
      AppColors.surfaceLight,
      Colors.white,
    ),
    _ServiceItem(
      'Currency',
      Icons.currency_exchange_rounded,
      AppColors.surfaceLight,
      Colors.white,
    ),
    _ServiceItem(
      'Shower',
      Icons.shower_rounded,
      AppColors.surfaceLight,
      Colors.white,
    ),
    _ServiceItem(
      'Support',
      Icons.headset_mic_rounded,
      AppColors.surfaceLight,
      Colors.white,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Services',
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Everything you need at Changi',
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          const LiveActivityBanner(
            title: 'Your boarding is coming up',
            time: '14:35',
            subtitle: '20 min left',
          ),

          const SizedBox(height: 24),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'All services',
              style: GoogleFonts.spaceGrotesk(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
          ),

          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.9,
              ),
              itemCount: _items.length,
              itemBuilder: (context, i) => _ServiceGridItem(item: _items[i]),
            ),
          ),

          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

class _ServiceItem {
  final String label;
  final IconData icon;
  final Color bg;
  final Color fg;

  const _ServiceItem(this.label, this.icon, this.bg, this.fg);
}

class _ServiceGridItem extends StatelessWidget {
  final _ServiceItem item;

  const _ServiceGridItem({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: item.bg,
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(item.icon, color: item.fg, size: 22),
          Text(
            item.label,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: item.fg,
            ),
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}
