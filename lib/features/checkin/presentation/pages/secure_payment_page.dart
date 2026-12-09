import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kiosksft_hotel/core/theme/app_theme.dart';
import 'package:kiosksft_hotel/core/widgets/ezinn_logo.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/bloc/checkin_bloc.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/bloc/checkin_event.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/bloc/checkin_state.dart';

class SecurePaymentPage extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const SecurePaymentPage({
    super.key,
    required this.onContinue,
    required this.onBack,
  });

  @override
  State<SecurePaymentPage> createState() => _SecurePaymentPageState();
}

class _SecurePaymentPageState extends State<SecurePaymentPage> {
  String _selectedMethod = 'Credit or Debit Card';

  void _onAuthorizePayment() {
    context.read<CheckinBloc>().add(
          AuthorizePayment(
            paymentMethod: _selectedMethod,
            amount: 16587.00,
          ),
        );
    widget.onContinue();
  }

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
                            const SizedBox(height: 16.0),

                            // Subheader & step badge
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 1000),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'CHECKOUT JOURNEY',
                                        style: GoogleFonts.hankenGrotesk(
                                          fontSize: 11.0,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 2.0,
                                          color: AppTheme.primary,
                                        ),
                                      ),
                                      const SizedBox(height: 4.0),
                                      Text(
                                        'Step 5 of 5 - Secure Payment',
                                        style: GoogleFonts.playfairDisplay(
                                          fontSize: isMobile ? 24.0 : 36.0,
                                          fontWeight: FontWeight.w500,
                                          color: AppTheme.onSurface,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        'ESTIMATED COMPLETION',
                                        style: GoogleFonts.hankenGrotesk(
                                          fontSize: 10.0,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 1.0,
                                          color: AppTheme.onSurfaceVariant,
                                        ),
                                      ),
                                      Text(
                                        '1 min',
                                        style: GoogleFonts.playfairDisplay(
                                          fontSize: 18.0,
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.primary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 8.0),
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 1000),
                              child: const Divider(color: AppTheme.outlineVariant, height: 1.0),
                            ),
                            const SizedBox(height: 36.0),

                            // Cards Side by Side (Reservation Detail & Select Payment Method)
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 1000),
                              child: Wrap(
                                spacing: 24.0,
                                runSpacing: 24.0,
                                children: [
                                  // Left Card: Reservation Detail
                                  SizedBox(
                                    width: isMobile ? constraints.maxWidth : 460.0,
                                    child: Container(
                                      padding: const EdgeInsets.all(32.0),
                                      decoration: AppTheme.glassDecoration(isHovered: false, borderRadius: 16.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Reservation Detail',
                                            style: GoogleFonts.playfairDisplay(
                                              fontSize: 22.0,
                                              fontWeight: FontWeight.w600,
                                              color: AppTheme.onSurface,
                                            ),
                                          ),
                                          const SizedBox(height: 24.0),
                                          _buildDetailLine(
                                            'ACCOMMODATION',
                                            state.selectedRoomName.isNotEmpty ? state.selectedRoomName : 'The Celestial Penthouse',
                                            'Oct 12 – Oct 16',
                                            '\$12,400.00',
                                          ),
                                          const SizedBox(height: 16.0),
                                          _buildDetailLine(
                                            'SERVICES',
                                            'Private Chauffeur & Spa Access',
                                            '',
                                            '\$2,150.00',
                                          ),
                                          const SizedBox(height: 16.0),
                                          _buildDetailLine(
                                            'TAXES & FEES',
                                            'Luxury Occupancy Tax (14%)',
                                            '',
                                            '\$2,037.00',
                                          ),
                                          const SizedBox(height: 24.0),
                                          const Divider(color: AppTheme.outlineVariant),
                                          const SizedBox(height: 16.0),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Total\nAmount',
                                                style: GoogleFonts.hankenGrotesk(
                                                  fontSize: 16.0,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppTheme.onSurface,
                                                ),
                                              ),
                                              Text(
                                                '\$16,587.00',
                                                style: GoogleFonts.playfairDisplay(
                                                  fontSize: 32.0,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppTheme.primary,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 24.0),
                                          Row(
                                            children: [
                                              const Icon(Icons.verified_user_outlined, size: 16.0, color: AppTheme.secondary),
                                              const SizedBox(width: 6.0),
                                              Text(
                                                'PCI-DSS COMPLIANT • END-TO-END ENCRYPTED',
                                                style: GoogleFonts.hankenGrotesk(
                                                  fontSize: 10.0,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppTheme.secondary,
                                                  letterSpacing: 1.0,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  // Right Card: Select Payment Method
                                  SizedBox(
                                    width: isMobile ? constraints.maxWidth : 480.0,
                                    child: Container(
                                      padding: const EdgeInsets.all(32.0),
                                      decoration: AppTheme.glassDecoration(isHovered: false, borderRadius: 16.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Select Payment Method',
                                            style: GoogleFonts.playfairDisplay(
                                              fontSize: 22.0,
                                              fontWeight: FontWeight.w600,
                                              color: AppTheme.onSurface,
                                            ),
                                          ),
                                          const SizedBox(height: 24.0),

                                          // Payment Option 1: Credit or Debit Card
                                          _buildPaymentOption(
                                            title: 'Credit or Debit Card',
                                            subtitle: 'Visa, Mastercard, Amex, JCB',
                                            icon: Icons.credit_card,
                                            isSelected: _selectedMethod == 'Credit or Debit Card',
                                            onTap: () => setState(() => _selectedMethod = 'Credit or Debit Card'),
                                          ),
                                          const SizedBox(height: 16.0),

                                          // Payment Option 2: Digital Wallet
                                          _buildPaymentOption(
                                            title: 'Digital Wallet',
                                            subtitle: 'Apple Pay, Google Pay, Samsung Pay',
                                            icon: Icons.account_balance_wallet_outlined,
                                            isSelected: _selectedMethod == 'Digital Wallet',
                                            onTap: () => setState(() => _selectedMethod = 'Digital Wallet'),
                                          ),

                                          const SizedBox(height: 36.0),

                                          // Authorize Button
                                          SizedBox(
                                            width: double.infinity,
                                            child: ElevatedButton.icon(
                                              onPressed: _onAuthorizePayment,
                                              icon: const Icon(Icons.lock, color: Colors.white, size: 18.0),
                                              label: Text(
                                                'AUTHORIZE PAYMENT',
                                                style: GoogleFonts.hankenGrotesk(
                                                  color: Colors.white,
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

                                          const SizedBox(height: 16.0),
                                          Center(
                                            child: Text(
                                              'By authorizing, you agree to the Luxury Stay Terms.',
                                              style: GoogleFonts.hankenGrotesk(
                                                fontSize: 12.0,
                                                color: AppTheme.onSurfaceVariant,
                                              ),
                                            ),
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
                        onTap: _onAuthorizePayment,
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

  Widget _buildDetailLine(String category, String item, String dates, String amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              category,
              style: GoogleFonts.hankenGrotesk(
                fontSize: 10.0,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                color: AppTheme.primary.withValues(alpha: 0.7),
              ),
            ),
            const SizedBox(height: 2.0),
            Text(
              item,
              style: GoogleFonts.playfairDisplay(
                fontSize: 16.0,
                fontWeight: FontWeight.w600,
                color: AppTheme.onSurface,
              ),
            ),
            if (dates.isNotEmpty)
              Text(
                dates,
                style: GoogleFonts.hankenGrotesk(
                  fontSize: 12.0,
                  color: AppTheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
        Text(
          amount,
          style: GoogleFonts.hankenGrotesk(
            fontSize: 15.0,
            fontWeight: FontWeight.bold,
            color: AppTheme.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentOption({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.0),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: isSelected ? 0.6 : 0.3),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: isSelected ? AppTheme.goldAccent : AppTheme.roseGold.withValues(alpha: 0.3),
            width: isSelected ? 2.0 : 1.0,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.primary, size: 28.0),
            const SizedBox(width: 16.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 15.0,
                      fontWeight: FontWeight.bold,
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
            ),
            Radio<bool>(
              value: true,
              groupValue: isSelected,
              activeColor: AppTheme.primary,
              onChanged: (_) => onTap(),
            ),
          ],
        ),
      ),
    );
  }
}
