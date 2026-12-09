import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kiosksft_hotel/core/theme/app_theme.dart';
import 'package:kiosksft_hotel/core/widgets/ezinn_logo.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/bloc/checkin_bloc.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/bloc/checkin_event.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/bloc/checkin_state.dart';

class CheckinCompletePage extends StatelessWidget {
  final VoidCallback onFinish;

  const CheckinCompletePage({
    super.key,
    required this.onFinish,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: BlocBuilder<CheckinBloc, CheckinState>(
          builder: (context, state) {
            return LayoutBuilder(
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
                            const SizedBox(height: 36.0),

                            // Main Glass Success Panel
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 640),
                              child: Container(
                                padding: const EdgeInsets.all(40.0),
                                decoration: AppTheme.glassDecoration(isHovered: false, borderRadius: 20.0),
                                child: Column(
                                  children: [
                                    // Golden Crest Badge Icon
                                    Container(
                                      width: 80.0,
                                      height: 80.0,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(color: AppTheme.goldAccent.withValues(alpha: 0.5), width: 1.5),
                                        color: AppTheme.primaryContainer.withValues(alpha: 0.15),
                                      ),
                                      child: const Center(
                                        child: Icon(Icons.check_circle_outline, color: AppTheme.primary, size: 44.0),
                                      ),
                                    ),
                                    const SizedBox(height: 24.0),

                                    // Main Headline
                                    Text(
                                      'Check-In Successful',
                                      style: GoogleFonts.playfairDisplay(
                                        fontSize: isMobile ? 32.0 : 44.0,
                                        fontWeight: FontWeight.w500,
                                        color: AppTheme.onSurface,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 8.0),
                                    Text(
                                      'Welcome Home. We have curated your perfect stay.',
                                      style: GoogleFonts.hankenGrotesk(
                                        fontSize: 15.0,
                                        color: AppTheme.onSurfaceVariant,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),

                                    const SizedBox(height: 32.0),

                                    // Assigned Residence Card
                                    Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.all(28.0),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(alpha: 0.6),
                                        borderRadius: BorderRadius.circular(12.0),
                                        border: const Border(
                                          left: BorderSide(color: AppTheme.goldAccent, width: 4.0),
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withValues(alpha: 0.04),
                                            blurRadius: 10.0,
                                          )
                                        ],
                                      ),
                                      child: Column(
                                        children: [
                                          Text(
                                            'ASSIGNED RESIDENCE',
                                            style: GoogleFonts.hankenGrotesk(
                                              fontSize: 11.0,
                                              fontWeight: FontWeight.bold,
                                              letterSpacing: 2.0,
                                              color: AppTheme.primary,
                                            ),
                                          ),
                                          const SizedBox(height: 6.0),
                                          Text(
                                            state.assignedSuite.isNotEmpty ? state.assignedSuite : 'Suite 402',
                                            style: GoogleFonts.playfairDisplay(
                                              fontSize: 36.0,
                                              fontWeight: FontWeight.bold,
                                              color: AppTheme.onSurface,
                                            ),
                                          ),
                                          const SizedBox(height: 4.0),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              const Icon(Icons.home, size: 14.0, color: AppTheme.onSurfaceVariant),
                                              const SizedBox(width: 6.0),
                                              Text(
                                                'Grand Presidential Suite • Garden View',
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

                                    const SizedBox(height: 32.0),

                                    // Action Buttons Row
                                    Row(
                                      children: [
                                        Expanded(
                                          child: ElevatedButton.icon(
                                            onPressed: () {
                                              context.read<CheckinBloc>().add(ResetCheckinFlow());
                                              onFinish();
                                            },
                                            icon: const Text(''),
                                            label: Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  'Finish',
                                                  style: GoogleFonts.hankenGrotesk(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                    letterSpacing: 1.5,
                                                    fontSize: 14.0,
                                                  ),
                                                ),
                                                const SizedBox(width: 8.0),
                                                const Icon(Icons.chevron_right, color: Colors.white, size: 18.0),
                                              ],
                                            ),
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: AppTheme.emeraldJade,
                                              padding: const EdgeInsets.symmetric(vertical: 18.0),
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(8.0),
                                              ),
                                              elevation: 4,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 16.0),
                                        Expanded(
                                          child: OutlinedButton.icon(
                                            onPressed: () {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'Printing receipt...',
                                                    style: GoogleFonts.hankenGrotesk(fontWeight: FontWeight.bold),
                                                  ),
                                                  backgroundColor: AppTheme.primary,
                                                ),
                                              );
                                            },
                                            icon: const Icon(Icons.print_outlined, color: AppTheme.primary, size: 18.0),
                                            label: Text(
                                              'Print Receipt',
                                              style: GoogleFonts.hankenGrotesk(
                                                color: AppTheme.primary,
                                                fontWeight: FontWeight.bold,
                                                letterSpacing: 1.0,
                                                fontSize: 13.0,
                                              ),
                                            ),
                                            style: OutlinedButton.styleFrom(
                                              padding: const EdgeInsets.symmetric(vertical: 18.0),
                                              side: BorderSide(color: AppTheme.roseGold.withValues(alpha: 0.5)),
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(8.0),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 24.0),

                            // Guest WiFi & Digital Key Cards
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 640),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.all(16.0),
                                      decoration: AppTheme.glassDecoration(isHovered: false, borderRadius: 12.0),
                                      child: Row(
                                        children: [
                                          const Icon(Icons.wifi, color: AppTheme.primary, size: 24.0),
                                          const SizedBox(width: 12.0),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'GUEST WIFI',
                                                style: GoogleFonts.hankenGrotesk(
                                                  fontSize: 10.0,
                                                  fontWeight: FontWeight.bold,
                                                  letterSpacing: 1.2,
                                                  color: AppTheme.primary,
                                                ),
                                              ),
                                              Text(
                                                'ELITE_GUEST_402',
                                                style: GoogleFonts.hankenGrotesk(
                                                  fontSize: 12.0,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppTheme.onSurface,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16.0),
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.all(16.0),
                                      decoration: AppTheme.glassDecoration(isHovered: false, borderRadius: 12.0),
                                      child: Row(
                                        children: [
                                          const Icon(Icons.phonelink_ring_outlined, color: AppTheme.primary, size: 24.0),
                                          const SizedBox(width: 12.0),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'DIGITAL KEY',
                                                style: GoogleFonts.hankenGrotesk(
                                                  fontSize: 10.0,
                                                  fontWeight: FontWeight.bold,
                                                  letterSpacing: 1.2,
                                                  color: AppTheme.primary,
                                                ),
                                              ),
                                              Text(
                                                'Active on mobile',
                                                style: GoogleFonts.hankenGrotesk(
                                                  fontSize: 12.0,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppTheme.onSurface,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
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
                        onTap: () {
                          context.read<CheckinBloc>().add(ResetCheckinFlow());
                          onFinish();
                        },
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
                        onTap: () {
                          context.read<CheckinBloc>().add(ResetCheckinFlow());
                          onFinish();
                        },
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
          EzinnLogo(height: isMobile ? 24.0 : 32.0),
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
}
