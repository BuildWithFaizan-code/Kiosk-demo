import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kiosksft_hotel/core/theme/app_theme.dart';
import 'package:kiosksft_hotel/core/widgets/ezinn_logo.dart';
import 'package:kiosksft_hotel/features/welcome/presentation/bloc/welcome_bloc.dart';
import 'package:kiosksft_hotel/features/welcome/presentation/bloc/welcome_event.dart';
import 'package:kiosksft_hotel/features/welcome/presentation/bloc/welcome_state.dart';

class WelcomePage extends StatefulWidget {
  final Function(String)? onActionSelected;

  const WelcomePage({super.key, this.onActionSelected});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> with TickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final AnimationController _shimmerController;
  
  late final Animation<double> _pulseAnimation;
  late final Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState();
    // Emblem pulse animation (4s cycle)
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
    
    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // Continuous background light sweep animation (8s cycle)
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    _shimmerAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _shimmerController, curve: Curves.linear),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: BlocListener<WelcomeBloc, WelcomeState>(
        listener: (context, state) {
          if (state is WelcomeActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Initiating: ${state.actionType}',
                  style: GoogleFonts.hankenGrotesk(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                backgroundColor: AppTheme.emeraldJade,
                duration: const Duration(seconds: 2),
              ),
            );
          } else if (state is WelcomeActionFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error: ${state.errorMessage}'),
                backgroundColor: AppTheme.error,
              ),
            );
          }
        },
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final double screenWidth = constraints.maxWidth;
              final double screenHeight = constraints.maxHeight;
              
              // Scale size factors
              final bool isMobile = screenWidth < 768;
              final double scaleFactor = isMobile ? screenWidth / 375 : screenWidth / 1080;
              final double horizontalPadding = isMobile ? 20.0 : AppTheme.marginDesktop;

              return Stack(
                children: [
                  // 1. Scrollable Main Layout
                  SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                              // TopAppBar Header
                              _buildHeader(isMobile),
                              
                              const SizedBox(height: 48.0),

                              // Central Emblem Section
                              _buildEmblemSection(isMobile, scaleFactor),
                              
                              const SizedBox(height: 48.0),

                              // Action Cards Vertical Stack
                              ConstrainedBox(
                                constraints: const BoxConstraints(maxWidth: 800),
                                child: Column(
                                  children: [
                                    _buildActionCard(
                                      context: context,
                                      category: "Service d'Arrivée",
                                      title: 'CHECK-IN (WALK-IN)',
                                      description: 'Begin your stay with us instantly. Our concierge will facilitate an immediate transition to your suite.',
                                      icon: Icons.login,
                                      onTap: () => _handleAction(context, 'CHECK-IN (WALK-IN)'),
                                    ),
                                    const SizedBox(height: 24.0),
                                    _buildActionCard(
                                      context: context,
                                      category: 'Priorité Réservée',
                                      title: 'CHECK-IN (RESERVATION)',
                                      description: 'Expedite your arrival. Your pre-selected preferences and suite are ready for your immediate enjoyment.',
                                      icon: Icons.book_online,
                                      onTap: () => _handleAction(context, 'CHECK-IN (RESERVATION)'),
                                    ),
                                    const SizedBox(height: 24.0),
                                    _buildActionCard(
                                      context: context,
                                      category: 'Moment Prolongé',
                                      title: 'EXTEND STAY',
                                      description: 'Because time here is timeless. Effortlessly request additional nights in your current residence.',
                                      icon: Icons.hourglass_empty,
                                      onTap: () => _handleAction(context, 'EXTEND STAY'),
                                    ),
                                    const SizedBox(height: 24.0),
                                    _buildActionCard(
                                      context: context,
                                      category: 'Départ Élégant',
                                      title: 'CHECK-OUT',
                                      description: 'A seamless conclusion to your journey. Review your account and depart with effortless grace.',
                                      icon: Icons.logout,
                                      onTap: () => _handleAction(context, 'CHECK-OUT'),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 64.0),

                              // Decorative Footer Quote
                              _buildFooterQuote(scaleFactor),

                              // Extra spacing for bottom navbar on mobile/portrait
                              SizedBox(height: isMobile ? 120.0 : 80.0),
                            ],
                          ),
                        ),
                      ),

                  // 2. Floating Edge Chevron Buttons
                  if (!isMobile) ...[
                    Positioned(
                      left: 16.0,
                      top: screenHeight / 2 - 32.0,
                      child: _buildEdgeChevron(Icons.chevron_left),
                    ),
                    Positioned(
                      right: 16.0,
                      top: screenHeight / 2 - 32.0,
                      child: _buildEdgeChevron(Icons.chevron_right),
                    ),
                  ],

                  ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(bool isMobile) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24.0),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Color(0x1AD0C5AF), // outlineVariant/30
            width: 1.0,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          EzinnLogo(height: isMobile ? 32.0 : 44.0),
          // Top bar Action Icons
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.home_outlined, color: AppTheme.primary),
                onPressed: () {},
                tooltip: 'Home',
              ),
              IconButton(
                icon: const Icon(Icons.help_outline, color: AppTheme.onSurfaceVariant),
                onPressed: () {},
                tooltip: 'Support',
              ),
              IconButton(
                icon: const Icon(Icons.info_outlined, color: AppTheme.onSurfaceVariant),
                onPressed: () {},
                tooltip: 'Info',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmblemSection(bool isMobile, double scaleFactor) {
    final double emblemSize = isMobile ? 120.0 : 160.0;
    return Column(
      children: [
        // Pulsing Gold Emblem Container
        AnimatedBuilder(
          animation: _pulseAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: _pulseAnimation.value,
              child: Container(
                width: emblemSize,
                height: emblemSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppTheme.primaryContainer.withValues(alpha: 0.5),
                    width: 2.0,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryContainer.withValues(
                        alpha: 0.25 * _pulseAnimation.value,
                      ),
                      blurRadius: 25.0 * _pulseAnimation.value,
                      spreadRadius: 2.0,
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Inner accent ring
                    Container(
                      margin: const EdgeInsets.all(6.0),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppTheme.primaryContainer.withValues(alpha: 0.35),
                          width: 1.0,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.apartment_rounded,
                      color: AppTheme.primary,
                      size: isMobile ? 48.0 : 64.0,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 32.0),
        
        // Subtitle & main welcome headings
        Text(
          "Welcome to the Extraordinary".toUpperCase(),
          style: GoogleFonts.hankenGrotesk(
            fontSize: isMobile ? 11.0 : 13.0,
            fontWeight: FontWeight.w600,
            letterSpacing: 4.0,
            color: AppTheme.primary,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12.0),
        Text(
          "Your Sanctuary Awaits",
          style: GoogleFonts.playfairDisplay(
            fontSize: isMobile ? 32.0 : 54.0,
            fontWeight: FontWeight.w500,
            fontStyle: FontStyle.italic,
            color: AppTheme.onSurface,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildActionCard({
    required BuildContext context,
    required String category,
    required String title,
    required String description,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return _HoverableActionCard(
      category: category,
      title: title,
      description: description,
      icon: icon,
      shimmerAnimation: _shimmerAnimation,
      onTap: onTap,
    );
  }

  Widget _buildEdgeChevron(IconData icon) {
    return Container(
      width: 56.0,
      height: 56.0,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: AppTheme.glassOpacity),
        shape: BoxShape.circle,
        border: Border.all(color: AppTheme.roseGold.withValues(alpha: 0.2)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryContainer.withValues(alpha: 0.05),
            blurRadius: 10.0,
          )
        ],
      ),
      child: Icon(icon, color: AppTheme.primary, size: 28.0),
    );
  }

  Widget _buildFooterQuote(double scaleFactor) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            '"True luxury is not the presence of things, but the absence of friction."',
            style: GoogleFonts.playfairDisplay(
              fontSize: 22.0,
              fontWeight: FontWeight.w400,
              fontStyle: FontStyle.italic,
              color: AppTheme.onSurfaceVariant.withValues(alpha: 0.7),
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 24.0),
        // Gradient separator line
        Container(
          width: 96.0,
          height: 1.0,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.transparent,
                AppTheme.primaryContainer,
                Colors.transparent,
              ],
            ),
          ),
        ),
      ],
    );
  }



  void _handleAction(BuildContext context, String actionType) {
    context.read<WelcomeBloc>().add(WelcomeActionSelected(actionType));
    if (widget.onActionSelected != null) {
      widget.onActionSelected!(actionType);
    }
  }
}

class _HoverableActionCard extends StatefulWidget {
  final String category;
  final String title;
  final String description;
  final IconData icon;
  final Animation<double> shimmerAnimation;
  final VoidCallback onTap;

  const _HoverableActionCard({
    required this.category,
    required this.title,
    required this.description,
    required this.icon,
    required this.shimmerAnimation,
    required this.onTap,
  });

  @override
  State<_HoverableActionCard> createState() => _HoverableActionCardState();
}

class _HoverableActionCardState extends State<_HoverableActionCard> with SingleTickerProviderStateMixin {
  bool _isHovered = false;
  Offset _localCursorPosition = Offset.zero;
  late final AnimationController _hoverAnimController;
  late final Animation<double> _expandAnimation;

  @override
  void initState() {
    super.initState();
    _hoverAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _expandAnimation = CurvedAnimation(
      parent: _hoverAnimController,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _hoverAnimController.dispose();
    super.dispose();
  }

  void _setHover(bool value) {
    setState(() => _isHovered = value);
    if (value) {
      _hoverAnimController.forward();
    } else {
      _hoverAnimController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _setHover(true),
      onExit: (_) => _setHover(false),
      onHover: (event) {
        setState(() {
          _localCursorPosition = event.localPosition;
        });
      },
      child: GestureDetector(
        onTapDown: (_) => _setHover(true),
        onTapCancel: () => _setHover(false),
        onTapUp: (_) => _setHover(false),
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(0.0, _isHovered ? -4.0 : 0.0, 0.0),
          decoration: AppTheme.glassDecoration(
            isHovered: _isHovered,
            borderRadius: AppTheme.radiusXl,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppTheme.radiusXl),
            child: Stack(
              children: [
                // 1. Moving pink light background layer (sweeping diagonally behind the blur)
                Positioned.fill(
                  child: AnimatedBuilder(
                    animation: widget.shimmerAnimation,
                    builder: (context, child) {
                      return CustomPaint(
                        painter: _BackgroundLightPainter(
                          animationValue: widget.shimmerAnimation.value,
                          lightColor: AppTheme.roseGold.withValues(alpha: 0.35),
                        ),
                      );
                    },
                  ),
                ),
                
                // 2. Glassmorphic Blur Layer
                Positioned.fill(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(
                      sigmaX: _isHovered ? AppTheme.glassHoverBlur : AppTheme.glassBlur,
                      sigmaY: _isHovered ? AppTheme.glassHoverBlur : AppTheme.glassBlur,
                    ),
                    child: Container(
                      color: Colors.white.withValues(
                        alpha: _isHovered ? 0.35 : 0.25, // High transparency to let background light pass
                      ),
                    ),
                  ),
                ),

                // 3. Dynamic Cursor-chasing border and main card content
                AnimatedBuilder(
                  animation: widget.shimmerAnimation,
                  builder: (context, child) {
                    return CustomPaint(
                      painter: _CursorChasingPainter(
                        cursorPosition: _localCursorPosition,
                        isHovered: _isHovered,
                        baseColor: AppTheme.roseGold.withValues(alpha: 0.15),
                        highlightColor: AppTheme.goldAccent,
                        borderRadius: AppTheme.radiusXl,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 28.0, horizontal: 32.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    widget.category.toUpperCase(),
                                    style: GoogleFonts.hankenGrotesk(
                                      fontSize: 11.0,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 1.5,
                                      color: AppTheme.primary.withValues(alpha: 0.6),
                                    ),
                                  ),
                                  const SizedBox(height: 4.0),
                                  AnimatedDefaultTextStyle(
                                    duration: const Duration(milliseconds: 200),
                                    style: GoogleFonts.playfairDisplay(
                                      fontSize: 24.0,
                                      fontWeight: FontWeight.w600,
                                      color: _isHovered ? AppTheme.primary : AppTheme.onSurface,
                                    ),
                                    child: Text(widget.title),
                                  ),
                                  SizeTransition(
                                    sizeFactor: _expandAnimation,
                                    axisAlignment: -1.0,
                                    child: FadeTransition(
                                      opacity: _expandAnimation,
                                      child: Padding(
                                        padding: const EdgeInsets.only(top: 8.0),
                                        child: Text(
                                          widget.description,
                                          style: GoogleFonts.hankenGrotesk(
                                            fontSize: 14.0,
                                            fontWeight: FontWeight.w400,
                                            color: AppTheme.onSurfaceVariant,
                                            height: 1.5,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16.0),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  widget.icon,
                                  size: 32.0,
                                  color: AppTheme.primary.withValues(alpha: 0.7),
                                ),
                                const SizedBox(width: 8.0),
                                AnimatedOpacity(
                                  opacity: _isHovered ? 1.0 : 0.0,
                                  duration: const Duration(milliseconds: 300),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    transform: Matrix4.translationValues(
                                      _isHovered ? 0.0 : -8.0, 0.0, 0.0,
                                    ),
                                    child: const Icon(
                                      Icons.arrow_forward,
                                      size: 18.0,
                                      color: AppTheme.primary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BackgroundLightPainter extends CustomPainter {
  final double animationValue;
  final Color lightColor;

  _BackgroundLightPainter({
    required this.animationValue,
    required this.lightColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()..style = PaintingStyle.fill;

    // Linear gradient at a 45-degree angle
    // dx coordinates shift dynamically from -2.0 to +2.0 to move the light band from left to right
    final double dx = -2.0 + (animationValue * 4.0);
    final gradient = LinearGradient(
      begin: Alignment(dx - 1.0, -1.0),
      end: Alignment(dx + 1.0, 1.0),
      colors: [
        Colors.transparent,
        lightColor,
        Colors.transparent,
      ],
      stops: const [0.3, 0.5, 0.7],
    );

    paint.shader = gradient.createShader(rect);
    canvas.drawRect(rect, paint);
  }

  @override
  bool shouldRepaint(covariant _BackgroundLightPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
        oldDelegate.lightColor != lightColor;
  }
}

class _CursorChasingPainter extends CustomPainter {
  final Offset cursorPosition;
  final bool isHovered;
  final Color baseColor;
  final Color highlightColor;
  final double borderRadius;

  _CursorChasingPainter({
    required this.cursorPosition,
    required this.isHovered,
    required this.baseColor,
    required this.highlightColor,
    required this.borderRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    if (isHovered) {
      paint.shader = RadialGradient(
        center: Alignment(
          (cursorPosition.dx / size.width) * 2 - 1,
          (cursorPosition.dy / size.height) * 2 - 1,
        ),
        radius: 0.6,
        colors: [
          highlightColor,
          AppTheme.roseGold.withValues(alpha: 0.2),
        ],
      ).createShader(rect);
    } else {
      paint.shader = LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          AppTheme.roseGold,
          Colors.transparent,
        ],
      ).createShader(rect);
    }

    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(covariant _CursorChasingPainter oldDelegate) {
    return oldDelegate.cursorPosition != cursorPosition ||
        oldDelegate.isHovered != isHovered ||
        oldDelegate.baseColor != baseColor ||
        oldDelegate.highlightColor != highlightColor;
  }
}
