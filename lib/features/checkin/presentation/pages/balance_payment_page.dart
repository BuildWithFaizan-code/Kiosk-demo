import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kiosksft_hotel/core/theme/app_theme.dart';
import 'package:kiosksft_hotel/core/widgets/ezinn_logo.dart';

class BalancePaymentPage extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const BalancePaymentPage({
    super.key,
    required this.onContinue,
    required this.onBack,
  });

  @override
  State<BalancePaymentPage> createState() => _BalancePaymentPageState();
}

class _BalancePaymentPageState extends State<BalancePaymentPage> {
  String _selectedMethod = 'CREDIT / DEBIT CARD';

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

                        // Step & Badge
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
                          decoration: BoxDecoration(
                            color: AppTheme.roseGold.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(4.0),
                          ),
                          child: Text(
                            'STEP 4 OF 5: RESERVATION SECURE',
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
                          'Outstanding Balance',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: isMobile ? 32.0 : 48.0,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        Text(
                          'Please finalize your payment to complete your check-in experience.',
                          style: GoogleFonts.hankenGrotesk(
                            fontSize: 14.0,
                            color: AppTheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 36.0),

                        // Glass Outstanding Balance Summary Card
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 720),
                          child: Container(
                            decoration: AppTheme.glassDecoration(isHovered: false, borderRadius: 16.0),
                            padding: const EdgeInsets.all(32.0),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'TOTAL AMOUNT',
                                      style: GoogleFonts.hankenGrotesk(
                                        fontSize: 12.0,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1.5,
                                        color: AppTheme.primary,
                                      ),
                                    ),
                                    Text(
                                      '\$2,450.00',
                                      style: GoogleFonts.playfairDisplay(
                                        fontSize: 22.0,
                                        fontWeight: FontWeight.w600,
                                        color: AppTheme.onSurface,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16.0),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'DEPOSIT PAID',
                                      style: GoogleFonts.hankenGrotesk(
                                        fontSize: 12.0,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1.5,
                                        color: AppTheme.secondary,
                                      ),
                                    ),
                                    Text(
                                      '-\$500.00',
                                      style: GoogleFonts.playfairDisplay(
                                        fontSize: 22.0,
                                        fontWeight: FontWeight.w600,
                                        color: AppTheme.secondary,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20.0),
                                const Divider(color: AppTheme.outlineVariant),
                                const SizedBox(height: 16.0),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Remaining\nBalance',
                                      style: GoogleFonts.playfairDisplay(
                                        fontSize: 22.0,
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.onSurface,
                                      ),
                                    ),
                                    Text(
                                      '\$1,950.00',
                                      style: GoogleFonts.playfairDisplay(
                                        fontSize: 36.0,
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.primary,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 28.0),

                        Text(
                          'SELECT PAYMENT METHOD',
                          style: GoogleFonts.hankenGrotesk(
                            fontSize: 11.0,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2.0,
                            color: AppTheme.primary,
                          ),
                        ),
                        const SizedBox(height: 16.0),

                        // Payment Methods Side-by-Side
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 720),
                          child: Row(
                            children: [
                              Expanded(
                                child: _buildMethodCard(
                                  title: 'CREDIT / DEBIT CARD',
                                  icon: Icons.credit_card,
                                  isSelected: _selectedMethod == 'CREDIT / DEBIT CARD',
                                  onTap: () => setState(() => _selectedMethod = 'CREDIT / DEBIT CARD'),
                                ),
                              ),
                              const SizedBox(width: 20.0),
                              Expanded(
                                child: _buildMethodCard(
                                  title: 'DIGITAL WALLET',
                                  icon: Icons.account_balance_wallet_outlined,
                                  isSelected: _selectedMethod == 'DIGITAL WALLET',
                                  onTap: () => setState(() => _selectedMethod = 'DIGITAL WALLET'),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 36.0),

                        // Pay & Complete Button
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 440),
                          child: ElevatedButton.icon(
                            onPressed: widget.onContinue,
                            icon: const Icon(Icons.arrow_forward, color: Colors.white, size: 18.0),
                            label: Text(
                              'PAY & COMPLETE CHECK-IN',
                              style: GoogleFonts.hankenGrotesk(
                                color: Colors.white,
                                fontSize: 14.0,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2.0,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.emeraldJade,
                              padding: const EdgeInsets.symmetric(vertical: 20.0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              elevation: 6,
                            ),
                          ),
                        ),

                        const SizedBox(height: 24.0),

                        // Security Trust Badges
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'PCI-DSS COMPLIANT   •   256-BIT SSL SECURE   •   CONTACTLESS ENABLED',
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 10.0,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                                color: AppTheme.onSurfaceVariant.withValues(alpha: 0.7),
                              ),
                            ),
                          ],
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

  Widget _buildMethodCard({
    required String title,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.0),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 28.0),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: isSelected ? 0.65 : 0.3),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: isSelected ? AppTheme.goldAccent : AppTheme.roseGold.withValues(alpha: 0.3),
            width: isSelected ? 2.0 : 1.0,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppTheme.goldAccent.withValues(alpha: 0.15),
                    blurRadius: 15.0,
                  )
                ]
              : [],
        ),
        child: Column(
          children: [
            Icon(icon, size: 32.0, color: AppTheme.primary),
            const SizedBox(height: 12.0),
            Text(
              title,
              style: GoogleFonts.hankenGrotesk(
                fontSize: 12.0,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                color: AppTheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
