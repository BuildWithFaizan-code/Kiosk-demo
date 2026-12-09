import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kiosksft_hotel/core/theme/app_theme.dart';
import 'package:kiosksft_hotel/core/widgets/ezinn_logo.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/bloc/checkin_bloc.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/bloc/checkin_event.dart';

class IdScanPage extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const IdScanPage({
    super.key,
    required this.onContinue,
    required this.onBack,
  });

  @override
  State<IdScanPage> createState() => _IdScanPageState();
}

class _IdScanPageState extends State<IdScanPage> with SingleTickerProviderStateMixin {
  late final AnimationController _scanAnimController;
  late final Animation<double> _scanAnimation;

  @override
  void initState() {
    super.initState();
    _scanAnimController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    _scanAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _scanAnimController, curve: Curves.linear),
    );
  }

  @override
  void dispose() {
    _scanAnimController.dispose();
    super.dispose();
  }

  void _onCaptureDocument() {
    context.read<CheckinBloc>().add(IdScanCaptured());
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
                        const SizedBox(height: 24.0),

                        // Progress Indicator
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 600),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'STEP 2 OF 5',
                                    style: GoogleFonts.hankenGrotesk(
                                      fontSize: 12.0,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 2.0,
                                      color: AppTheme.primary,
                                    ),
                                  ),
                                  Text(
                                    'IDENTITY VERIFICATION',
                                    style: GoogleFonts.hankenGrotesk(
                                      fontSize: 12.0,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 1.5,
                                      color: AppTheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8.0),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(4.0),
                                child: LinearProgressIndicator(
                                  value: 0.40,
                                  minHeight: 4.0,
                                  backgroundColor: AppTheme.surfaceContainer,
                                  valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primary),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 36.0),

                        // Grid Content (Instructions + Scan Viewport)
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1100),
                          child: Wrap(
                            spacing: 24.0,
                            runSpacing: 24.0,
                            children: [
                              // Left Bento Column
                              SizedBox(
                                width: isMobile ? constraints.maxWidth : 340.0,
                                child: Column(
                                  children: [
                                    // Passport Scan Info Card
                                    Container(
                                      padding: const EdgeInsets.all(28.0),
                                      decoration: AppTheme.glassDecoration(
                                        isHovered: false,
                                        borderRadius: 12.0,
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Passport Scan',
                                            style: GoogleFonts.playfairDisplay(
                                              fontSize: 24.0,
                                              fontWeight: FontWeight.w600,
                                              color: AppTheme.onSurface,
                                            ),
                                          ),
                                          const SizedBox(height: 12.0),
                                          Text(
                                            'To ensure the security and exclusivity of your stay, please present your valid passport to the camera. Ensure the photo page is clearly visible and within the frame.',
                                            style: GoogleFonts.hankenGrotesk(
                                              fontSize: 14.0,
                                              height: 1.6,
                                              color: AppTheme.onSurfaceVariant,
                                            ),
                                          ),
                                          const SizedBox(height: 16.0),
                                          _buildCheckItem('Avoid glare and reflections'),
                                          const SizedBox(height: 8.0),
                                          _buildCheckItem('Keep edges within boundaries'),
                                        ],
                                      ),
                                    ),

                                    const SizedBox(height: 16.0),

                                    // Encrypted Upload Security Card
                                    Container(
                                      padding: const EdgeInsets.all(20.0),
                                      decoration: AppTheme.glassDecoration(
                                        isHovered: false,
                                        borderRadius: 12.0,
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 48.0,
                                            height: 48.0,
                                            decoration: BoxDecoration(
                                              color: AppTheme.primaryContainer.withValues(alpha: 0.2),
                                              shape: BoxShape.circle,
                                            ),
                                            child: const Icon(Icons.lock_outline, color: AppTheme.primary, size: 24.0),
                                          ),
                                          const SizedBox(width: 16.0),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'ENCRYPTED UPLOAD',
                                                style: GoogleFonts.hankenGrotesk(
                                                  fontSize: 11.0,
                                                  fontWeight: FontWeight.bold,
                                                  letterSpacing: 1.2,
                                                  color: AppTheme.onSurface,
                                                ),
                                              ),
                                              Text(
                                                'AES-256 standard security',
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
                                  ],
                                ),
                              ),

                              // Right Scan Camera Viewport
                              SizedBox(
                                width: isMobile ? constraints.maxWidth : 680.0,
                                child: Container(
                                  height: 420.0,
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(
                                    color: AppTheme.surfaceDim,
                                    borderRadius: BorderRadius.circular(16.0),
                                    border: Border.all(color: AppTheme.roseGold.withValues(alpha: 0.4)),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.08),
                                        blurRadius: 20.0,
                                      ),
                                    ],
                                  ),
                                  child: Stack(
                                    children: [
                                      // Simulated camera preview background image
                                      Positioned.fill(
                                        child: Image.asset(
                                          'id_scan.jpg',
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) {
                                            return Container(
                                              color: const Color(0xFFE5E2E1),
                                              child: const Center(
                                                child: Icon(Icons.camera_alt, size: 64.0, color: AppTheme.primary),
                                              ),
                                            );
                                          },
                                        ),
                                      ),

                                      // Camera Active Status Badge
                                      Positioned(
                                        top: 16.0,
                                        right: 16.0,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
                                          decoration: BoxDecoration(
                                            color: Colors.white.withValues(alpha: 0.8),
                                            borderRadius: BorderRadius.circular(20.0),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Container(
                                                width: 8.0,
                                                height: 8.0,
                                                decoration: const BoxDecoration(
                                                  color: AppTheme.secondary,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                              const SizedBox(width: 6.0),
                                              Text(
                                                'CAMERA ACTIVE',
                                                style: GoogleFonts.hankenGrotesk(
                                                  fontSize: 10.0,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppTheme.secondary,
                                                  letterSpacing: 1.0,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),

                                      // Scanning Frame & Moving Laser
                                      Center(
                                        child: Container(
                                          width: 380.0,
                                          height: 240.0,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(12.0),
                                            border: Border.all(
                                              color: AppTheme.primaryContainer.withValues(alpha: 0.5),
                                              width: 2.0,
                                            ),
                                          ),
                                          child: Stack(
                                            children: [
                                              // Animated Laser Scan Line
                                              AnimatedBuilder(
                                                animation: _scanAnimation,
                                                builder: (context, child) {
                                                  return Positioned(
                                                    top: _scanAnimation.value * 236.0,
                                                    left: 0,
                                                    right: 0,
                                                    child: Container(
                                                      height: 3.0,
                                                      decoration: BoxDecoration(
                                                        color: AppTheme.emeraldJade,
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color: AppTheme.emeraldJade.withValues(alpha: 0.8),
                                                            blurRadius: 10.0,
                                                            spreadRadius: 2.0,
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                                },
                                              ),
                                              // Passport Icon Outline Overlay
                                              Center(
                                                child: Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Icon(
                                                      Icons.account_box_outlined,
                                                      size: 64.0,
                                                      color: AppTheme.primary.withValues(alpha: 0.6),
                                                    ),
                                                    const SizedBox(height: 8.0),
                                                    Text(
                                                      'ALIGN PASSPORT HERE',
                                                      style: GoogleFonts.hankenGrotesk(
                                                        fontSize: 11.0,
                                                        fontWeight: FontWeight.bold,
                                                        letterSpacing: 2.0,
                                                        color: AppTheme.primary,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),

                                      // Camera Controls Bottom Bar
                                      Positioned(
                                        bottom: 24.0,
                                        left: 0,
                                        right: 0,
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            _buildCircularCamBtn(Icons.flash_on),
                                            const SizedBox(width: 20.0),
                                            ElevatedButton(
                                              onPressed: _onCaptureDocument,
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: AppTheme.emeraldJade,
                                                padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.circular(30.0),
                                                ),
                                                elevation: 8,
                                              ),
                                              child: Text(
                                                'CAPTURE DOCUMENT',
                                                style: GoogleFonts.hankenGrotesk(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  letterSpacing: 1.5,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 20.0),
                                            _buildCircularCamBtn(Icons.flip_camera_ios),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24.0),

                        // Footer manual option
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1100),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton.icon(
                                onPressed: widget.onContinue,
                                icon: const Icon(Icons.help_outline, size: 18.0, color: AppTheme.onSurfaceVariant),
                                label: Text(
                                  'Manual Entry instead',
                                  style: GoogleFonts.hankenGrotesk(
                                    fontSize: 13.0,
                                    color: AppTheme.onSurfaceVariant,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        'CURRENT VERIFICATION',
                                        style: GoogleFonts.hankenGrotesk(
                                          fontSize: 10.0,
                                          color: AppTheme.onSurfaceVariant,
                                          letterSpacing: 1.0,
                                        ),
                                      ),
                                      Text(
                                        'Passport: Not Started',
                                        style: GoogleFonts.hankenGrotesk(
                                          fontSize: 13.0,
                                          color: AppTheme.primary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(width: 12.0),
                                  const Icon(Icons.hourglass_empty, color: AppTheme.outline),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 40.0),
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
                    onTap: _onCaptureDocument,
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
              SizedBox(width: 16.0),
              Icon(Icons.info_outlined, color: AppTheme.primary),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCheckItem(String text) {
    return Row(
      children: [
        const Icon(Icons.check_circle, color: AppTheme.secondary, size: 18.0),
        const SizedBox(width: 8.0),
        Text(
          text,
          style: GoogleFonts.hankenGrotesk(
            fontSize: 13.0,
            color: AppTheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildCircularCamBtn(IconData icon) {
    return Container(
      width: 50.0,
      height: 50.0,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.3),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withValues(alpha: 0.5)),
      ),
      child: Icon(icon, color: Colors.white, size: 22.0),
    );
  }
}
