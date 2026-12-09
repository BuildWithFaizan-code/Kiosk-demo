import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kiosksft_hotel/core/theme/app_theme.dart';
import 'package:kiosksft_hotel/core/widgets/ezinn_logo.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/bloc/checkin_bloc.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/bloc/checkin_event.dart';

class AvailableRoomsPage extends StatelessWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const AvailableRoomsPage({
    super.key,
    required this.onContinue,
    required this.onBack,
  });

  void _onConfirmRoom(BuildContext context, String name, String floor, String view, double rate) {
    context.read<CheckinBloc>().add(
          ConfirmRoomSelection(
            roomName: name,
            floor: floor,
            view: view,
            rate: rate,
          ),
        );
    onContinue();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 768;
            final double horizontalPadding = isMobile ? 20.0 : AppTheme.marginDesktop;

            return Stack(
              children: [
                SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Header
                        _buildHeader(isMobile),
                        const SizedBox(height: 16.0),

                        // Sub-header step badge
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
                          decoration: BoxDecoration(
                            color: AppTheme.roseGold.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(4.0),
                          ),
                          child: Text(
                            'STEP 4 OF 5: AVAILABLE SANCTUARY',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 11.0,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2.0,
                              color: AppTheme.primary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16.0),

                        // Title & Subtitle
                        Text(
                          'Refined Selections',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: isMobile ? 32.0 : 48.0,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        Text(
                          'Please select the residence that best mirrors your desired experience at L\'Élite Grand.',
                          style: GoogleFonts.hankenGrotesk(
                            fontSize: 14.0,
                            color: AppTheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 40.0),

                        // Available Rooms Glass Table
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1000),
                          child: Container(
                            decoration: AppTheme.glassDecoration(isHovered: false, borderRadius: 16.0),
                            padding: const EdgeInsets.all(24.0),
                            child: Column(
                              children: [
                                // Table Column Headers
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 16.0),
                                  child: Row(
                                    children: [
                                      Expanded(flex: 3, child: _buildTableHeader('ROOM TYPE')),
                                      Expanded(flex: 2, child: _buildTableHeader('FLOOR')),
                                      Expanded(flex: 2, child: _buildTableHeader('VIEW')),
                                      Expanded(flex: 2, child: _buildTableHeader('RATE / NIGHT')),
                                      Expanded(flex: 2, child: _buildTableHeader('ACTION', alignRight: true)),
                                    ],
                                  ),
                                ),
                                const Divider(color: AppTheme.outlineVariant, height: 1.0),

                                // Row 1
                                _buildTableRow(
                                  context: context,
                                  title: 'Executive Sanctuary',
                                  subtitle: '750 sq.ft | King Bed',
                                  floor: '42nd Floor',
                                  view: 'Ocean & Skyline',
                                  rate: '\$1,250',
                                  numericRate: 1250.0,
                                  icon: Icons.landscape,
                                  isMobile: isMobile,
                                ),
                                const Divider(color: AppTheme.outlineVariant, height: 1.0),

                                // Row 2
                                _buildTableRow(
                                  context: context,
                                  title: 'Premium Horizon',
                                  subtitle: '520 sq.ft | King Bed',
                                  floor: '28th Floor',
                                  view: 'Royal Gardens',
                                  rate: '\$850',
                                  numericRate: 850.0,
                                  icon: Icons.park,
                                  isMobile: isMobile,
                                ),
                                const Divider(color: AppTheme.outlineVariant, height: 1.0),

                                // Row 3
                                _buildTableRow(
                                  context: context,
                                  title: 'Deluxe Serenity',
                                  subtitle: '450 sq.ft | Queen Bed',
                                  floor: '15th Floor',
                                  view: 'Inner Courtyard',
                                  rate: '\$620',
                                  numericRate: 620.0,
                                  icon: Icons.wb_sunny_outlined,
                                  isMobile: isMobile,
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 60.0),
                      ],
                    ),
                  ),
                ),

                // Side Nav Chevrons
                Positioned(
                  left: 16.0,
                  top: constraints.maxHeight / 2 - 28.0,
                  child: InkWell(
                    onTap: onBack,
                    child: Container(
                      width: 56.0,
                      height: 56.0,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.5),
                        shape: BoxShape.circle,
                        border: Border.all(color: AppTheme.roseGold.withValues(alpha: 0.3)),
                      ),
                      child: const Icon(Icons.chevron_left, color: AppTheme.primary, size: 28.0),
                    ),
                  ),
                ),
                Positioned(
                  right: 16.0,
                  top: constraints.maxHeight / 2 - 28.0,
                  child: InkWell(
                    onTap: onContinue,
                    child: Container(
                      width: 56.0,
                      height: 56.0,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.5),
                        shape: BoxShape.circle,
                        border: Border.all(color: AppTheme.roseGold.withValues(alpha: 0.3)),
                      ),
                      child: const Icon(Icons.chevron_right, color: AppTheme.primary, size: 28.0),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(bool isMobile) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: AppTheme.primary),
                onPressed: onBack,
              ),
              const SizedBox(width: 8.0),
              EzinnLogo(height: isMobile ? 24.0 : 32.0),
            ],
          ),
          Row(
            children: const [
              Icon(Icons.home_outlined, color: AppTheme.primary),
              SizedBox(width: 16.0),
              Icon(Icons.help_outline, color: AppTheme.primary),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeader(String text, {bool alignRight = false}) {
    return Text(
      text,
      textAlign: alignRight ? TextAlign.right : TextAlign.left,
      style: GoogleFonts.hankenGrotesk(
        fontSize: 11.0,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.5,
        color: AppTheme.primary.withValues(alpha: 0.7),
      ),
    );
  }

  Widget _buildTableRow({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String floor,
    required String view,
    required String rate,
    required double numericRate,
    required IconData icon,
    required bool isMobile,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0),
      child: Row(
        children: [
          // Room Type Thumbnail & Info
          Expanded(
            flex: 3,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.asset(
                    'available_rooms.jpg',
                    width: 70.0,
                    height: 50.0,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 70.0,
                      height: 50.0,
                      color: AppTheme.surfaceContainer,
                      child: const Icon(Icons.bed, color: AppTheme.primary),
                    ),
                  ),
                ),
                const SizedBox(width: 16.0),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 18.0,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.onSurface,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 12.0,
                        color: AppTheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Floor
          Expanded(
            flex: 2,
            child: Text(
              floor,
              style: GoogleFonts.hankenGrotesk(
                fontSize: 14.0,
                color: AppTheme.onSurface,
              ),
            ),
          ),

          // View
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Icon(icon, size: 16.0, color: AppTheme.goldAccent),
                const SizedBox(width: 6.0),
                Expanded(
                  child: Text(
                    view,
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 13.0,
                      color: AppTheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Rate
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rate,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primary,
                  ),
                ),
                Text(
                  'USD / NIGHT',
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 10.0,
                    color: AppTheme.onSurfaceVariant,
                    letterSpacing: 1.0,
                  ),
                ),
              ],
            ),
          ),

          // Action Button
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                onPressed: () => _onConfirmRoom(context, title, floor, view, numericRate),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.emeraldJade,
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 14.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: Text(
                  'CONFIRM',
                  style: GoogleFonts.hankenGrotesk(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                    fontSize: 12.0,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
