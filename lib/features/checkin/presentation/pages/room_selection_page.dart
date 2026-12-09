import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kiosksft_hotel/core/theme/app_theme.dart';
import 'package:kiosksft_hotel/core/widgets/ezinn_logo.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/bloc/checkin_bloc.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/bloc/checkin_event.dart';

class RoomSelectionPage extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const RoomSelectionPage({
    super.key,
    required this.onContinue,
    required this.onBack,
  });

  @override
  State<RoomSelectionPage> createState() => _RoomSelectionPageState();
}

class _RoomSelectionPageState extends State<RoomSelectionPage> {
  void _onSelectRoom(String name, double rate) {
    context.read<CheckinBloc>().add(
          SelectRoomType(roomName: name, ratePerNight: rate),
        );
    widget.onContinue();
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

                        // Progress Indicator
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 800),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'STEP 1 OF 5',
                                    style: GoogleFonts.hankenGrotesk(
                                      fontSize: 11.0,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 2.0,
                                      color: AppTheme.primary,
                                    ),
                                  ),
                                  Text(
                                    '20% COMPLETE',
                                    style: GoogleFonts.hankenGrotesk(
                                      fontSize: 11.0,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.5,
                                      color: AppTheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8.0),
                              Text(
                                'Select Your Sanctuary',
                                style: GoogleFonts.playfairDisplay(
                                  fontSize: isMobile ? 28.0 : 40.0,
                                  fontWeight: FontWeight.w500,
                                  color: AppTheme.onSurface,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 36.0),

                        // Room Cards Stack
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 900),
                          child: Column(
                            children: [
                              _buildRoomCard(
                                tag: 'CLASSIC ELEGANCE',
                                title: 'Deluxe Room',
                                description: 'Experience the quintessence of L\'Élite\'s hospitality. A masterfully designed space balancing minimalist aesthetics with prestigious comfort.',
                                price: '\$540',
                                features: const [
                                  '45 sqm Sanctuary',
                                  'Italian Marble Bath',
                                  'Ultra-High Speed Fiber',
                                ],
                                imageAsset: 'room_selection.jpg',
                                isMobile: isMobile,
                                onSelect: () => _onSelectRoom('Deluxe Room', 540.0),
                              ),
                              const SizedBox(height: 24.0),
                              _buildRoomCard(
                                tag: 'ELEVATED VIEW',
                                title: 'Premium Room',
                                description: 'Elevated positioning within the Grand Tower offers panoramic city views. Enhanced with a private terrace and customized aromatherapy selections.',
                                price: '\$820',
                                features: const [
                                  'Panoramic Terrace',
                                  'Nespresso Gold Station',
                                  '24/7 Butler Access',
                                ],
                                imageAsset: 'room_selection.jpg',
                                isMobile: isMobile,
                                onSelect: () => _onSelectRoom('Premium Room', 820.0),
                              ),
                              const SizedBox(height: 24.0),
                              _buildRoomCard(
                                tag: 'THE APEX',
                                title: 'Executive Suite',
                                description: 'Our most prestigious accommodation. A sprawling suite featuring a separate salon, artisanal bar, and a bathroom that serves as a private spa sanctuary.',
                                price: '\$1,450',
                                features: const [
                                  'Private Living Salon',
                                  'In-Suite Spa Services',
                                  'VIP Chauffeur Transfer',
                                ],
                                imageAsset: 'room_selection.jpg',
                                isMobile: isMobile,
                                onSelect: () => _onSelectRoom('Executive Suite', 1450.0),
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
                    onTap: widget.onBack,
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
                    onTap: widget.onContinue,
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
                onPressed: widget.onBack,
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

  Widget _buildRoomCard({
    required String tag,
    required String title,
    required String description,
    required String price,
    required List<String> features,
    required String imageAsset,
    required bool isMobile,
    required VoidCallback onSelect,
  }) {
    return Container(
      decoration: AppTheme.glassDecoration(isHovered: false, borderRadius: 16.0),
      clipBehavior: Clip.antiAlias,
      child: Flex(
        direction: isMobile ? Axis.vertical : Axis.horizontal,
        children: [
          // Room Image Thumbnail
          SizedBox(
            width: isMobile ? double.infinity : 360.0,
            height: isMobile ? 200.0 : 280.0,
            child: Image.asset(
              imageAsset,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: AppTheme.surfaceContainerHigh,
                  child: const Center(
                    child: Icon(Icons.bed, size: 48.0, color: AppTheme.primary),
                  ),
                );
              },
            ),
          ),

          // Room Details Body
          Expanded(
            flex: isMobile ? 0 : 1,
            child: Padding(
              padding: const EdgeInsets.all(28.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryContainer.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                        child: Text(
                          tag,
                          style: GoogleFonts.hankenGrotesk(
                            fontSize: 10.0,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                            color: AppTheme.primary,
                          ),
                        ),
                      ),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'STARTING FROM\n',
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 9.0,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.onSurfaceVariant,
                                letterSpacing: 1.0,
                              ),
                            ),
                            TextSpan(
                              text: price,
                              style: GoogleFonts.playfairDisplay(
                                fontSize: 24.0,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.primary,
                              ),
                            ),
                            TextSpan(
                              text: ' /night',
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
                  const SizedBox(height: 8.0),
                  Text(
                    title,
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 24.0,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    description,
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 13.0,
                      color: AppTheme.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16.0),

                  // Feature Pills
                  Wrap(
                    spacing: 16.0,
                    runSpacing: 8.0,
                    children: features.map((feat) {
                      return Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.check, size: 14.0, color: AppTheme.primary),
                          const SizedBox(width: 4.0),
                          Text(
                            feat,
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 12.0,
                              color: AppTheme.onSurface,
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 20.0),

                  // Select Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: onSelect,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF735C00),
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                      ),
                      child: Text(
                        'SELECT THIS ROOM',
                        style: GoogleFonts.hankenGrotesk(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2.0,
                          fontSize: 12.0,
                        ),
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
