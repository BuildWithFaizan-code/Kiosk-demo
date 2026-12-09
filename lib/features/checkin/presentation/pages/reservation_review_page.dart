import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kiosksft_hotel/core/theme/app_theme.dart';
import 'package:kiosksft_hotel/core/widgets/ezinn_logo.dart';

class ReservationReviewPage extends StatelessWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const ReservationReviewPage({
    super.key,
    required this.onContinue,
    required this.onBack,
  });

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
                        _buildHeader(isMobile, onBack),
                        const SizedBox(height: 16.0),

                        // Stepper Indicator (1 2 3 4)
                        _buildStepperIndicator(),
                        const SizedBox(height: 24.0),

                        // Title & Subtitle
                        Text(
                          'Confirm Your Stay',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: isMobile ? 32.0 : 44.0,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        Text(
                          'Please review your reservation details below before proceeding to identity verification.',
                          style: GoogleFonts.hankenGrotesk(
                            fontSize: 14.0,
                            color: AppTheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 36.0),

                        // Glassmorphic Reservation Detail Card
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 820),
                          child: Container(
                            decoration: AppTheme.glassDecoration(isHovered: false, borderRadius: 16.0),
                            padding: const EdgeInsets.all(28.0),
                            child: Flex(
                              direction: isMobile ? Axis.vertical : Axis.horizontal,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // Left Room Preview Photo
                                Container(
                                  width: isMobile ? double.infinity : 280.0,
                                  height: isMobile ? 200.0 : 260.0,
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                  child: Image.asset(
                                    'reservation_review.jpg',
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) => Container(
                                      color: AppTheme.surfaceContainerHigh,
                                      child: const Center(
                                        child: Icon(Icons.king_bed_outlined, size: 48.0, color: AppTheme.primary),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 28.0, height: 20.0),

                                // Right Details Body
                                Expanded(
                                  flex: isMobile ? 0 : 1,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'GUEST NAME',
                                                style: GoogleFonts.hankenGrotesk(
                                                  fontSize: 10.0,
                                                  fontWeight: FontWeight.bold,
                                                  letterSpacing: 1.5,
                                                  color: AppTheme.primary,
                                                ),
                                              ),
                                              Text(
                                                'Julian Alexander Vance',
                                                style: GoogleFonts.playfairDisplay(
                                                  fontSize: 22.0,
                                                  fontWeight: FontWeight.w600,
                                                  color: AppTheme.onSurface,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
                                            decoration: BoxDecoration(
                                              color: AppTheme.secondaryContainer.withValues(alpha: 0.3),
                                              borderRadius: BorderRadius.circular(20.0),
                                            ),
                                            child: Text(
                                              'RESERVATION: #LX-9902',
                                              style: GoogleFonts.hankenGrotesk(
                                                fontSize: 11.0,
                                                fontWeight: FontWeight.bold,
                                                color: AppTheme.secondary,
                                                letterSpacing: 1.0,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 20.0),

                                      Row(
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'CHECK-IN',
                                                  style: GoogleFonts.hankenGrotesk(
                                                    fontSize: 10.0,
                                                    fontWeight: FontWeight.bold,
                                                    letterSpacing: 1.5,
                                                    color: AppTheme.primary,
                                                  ),
                                                ),
                                                Text(
                                                  'Oct 14, 2023',
                                                  style: GoogleFonts.hankenGrotesk(
                                                    fontSize: 15.0,
                                                    fontWeight: FontWeight.bold,
                                                    color: AppTheme.onSurface,
                                                  ),
                                                ),
                                                Text(
                                                  'After 15:00',
                                                  style: GoogleFonts.hankenGrotesk(
                                                    fontSize: 12.0,
                                                    color: AppTheme.onSurfaceVariant,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'CHECK-OUT',
                                                  style: GoogleFonts.hankenGrotesk(
                                                    fontSize: 10.0,
                                                    fontWeight: FontWeight.bold,
                                                    letterSpacing: 1.5,
                                                    color: AppTheme.primary,
                                                  ),
                                                ),
                                                Text(
                                                  'Oct 19, 2023',
                                                  style: GoogleFonts.hankenGrotesk(
                                                    fontSize: 15.0,
                                                    fontWeight: FontWeight.bold,
                                                    color: AppTheme.onSurface,
                                                  ),
                                                ),
                                                Text(
                                                  'Before 11:00',
                                                  style: GoogleFonts.hankenGrotesk(
                                                    fontSize: 12.0,
                                                    color: AppTheme.onSurfaceVariant,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 16.0),

                                      Text(
                                        'ROOM TYPE',
                                        style: GoogleFonts.hankenGrotesk(
                                          fontSize: 10.0,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 1.5,
                                          color: AppTheme.primary,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          const Icon(Icons.star_outline, color: AppTheme.secondary, size: 18.0),
                                          const SizedBox(width: 6.0),
                                          Text(
                                            'Executive Sanctuary',
                                            style: GoogleFonts.hankenGrotesk(
                                              fontSize: 14.0,
                                              fontWeight: FontWeight.bold,
                                              color: AppTheme.onSurface,
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 20.0),
                                      const Divider(color: AppTheme.outlineVariant),
                                      const SizedBox(height: 12.0),

                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'TOTAL STAY',
                                                style: GoogleFonts.hankenGrotesk(
                                                  fontSize: 10.0,
                                                  fontWeight: FontWeight.bold,
                                                  letterSpacing: 1.5,
                                                  color: AppTheme.primary,
                                                ),
                                              ),
                                              Text(
                                                '\$4,250.00',
                                                style: GoogleFonts.playfairDisplay(
                                                  fontSize: 28.0,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppTheme.primary,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                              Text(
                                                'Inclusive of all luxury amenities',
                                                style: GoogleFonts.hankenGrotesk(
                                                  fontSize: 11.0,
                                                  fontStyle: FontStyle.italic,
                                                  color: AppTheme.onSurfaceVariant,
                                                ),
                                              ),
                                              Text(
                                                'View Breakdown',
                                                style: GoogleFonts.hankenGrotesk(
                                                  fontSize: 12.0,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppTheme.primary,
                                                  decoration: TextDecoration.underline,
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

                        const SizedBox(height: 36.0),

                        // Action Button
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 480),
                          child: ElevatedButton(
                            onPressed: onContinue,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.emeraldJade,
                              padding: const EdgeInsets.symmetric(vertical: 20.0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              elevation: 6,
                            ),
                            child: Center(
                              child: Text(
                                'CONFIRM & PROCEED TO SCAN ID',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Colors.white,
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2.0,
                                ),
                              ),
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

  Widget _buildHeader(bool isMobile, VoidCallback onBack) {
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

  Widget _buildStepperIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildStepBadge('1', isCompleted: true),
        _buildStepLine(),
        _buildStepBadge('2', isActive: true),
        _buildStepLine(),
        _buildStepBadge('3'),
        _buildStepLine(),
        _buildStepBadge('4'),
        const SizedBox(width: 16.0),
        Text(
          'STEP 2 OF 4',
          style: GoogleFonts.hankenGrotesk(
            fontSize: 11.0,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
            color: AppTheme.primary,
          ),
        ),
      ],
    );
  }

  Widget _buildStepBadge(String text, {bool isActive = false, bool isCompleted = false}) {
    return Container(
      width: 32.0,
      height: 32.0,
      decoration: BoxDecoration(
        color: isCompleted
            ? AppTheme.primary
            : isActive
                ? AppTheme.roseGold.withValues(alpha: 0.3)
                : Colors.transparent,
        shape: BoxShape.circle,
        border: Border.all(
          color: isActive || isCompleted ? AppTheme.primary : AppTheme.outlineVariant,
          width: 1.5,
        ),
      ),
      child: Center(
        child: Text(
          text,
          style: GoogleFonts.hankenGrotesk(
            fontSize: 13.0,
            fontWeight: FontWeight.bold,
            color: isCompleted ? Colors.white : AppTheme.primary,
          ),
        ),
      ),
    );
  }

  Widget _buildStepLine() {
    return Container(
      width: 24.0,
      height: 1.5,
      color: AppTheme.outlineVariant,
      margin: const EdgeInsets.symmetric(horizontal: 4.0),
    );
  }
}
