import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kiosksft_hotel/core/theme/app_theme.dart';
import 'package:kiosksft_hotel/core/widgets/ezinn_logo.dart';

class BookingRetrievalPage extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const BookingRetrievalPage({
    super.key,
    required this.onContinue,
    required this.onBack,
  });

  @override
  State<BookingRetrievalPage> createState() => _BookingRetrievalPageState();
}

class _BookingRetrievalPageState extends State<BookingRetrievalPage> {
  final TextEditingController _bookingController = TextEditingController(text: 'E.G. LUX-7782');
  final TextEditingController _lastNameController = TextEditingController(text: 'Last Name');
  int _activeFieldIndex = 0; // 0: Booking Number, 1: Last Name
  bool _isShift = false;

  TextEditingController get _activeController => _activeFieldIndex == 0 ? _bookingController : _lastNameController;

  void _onKeyPress(String key) {
    if (_activeController.text == 'E.G. LUX-7782' || _activeController.text == 'Last Name') {
      _activeController.text = '';
    }

    if (key == 'BACK') {
      if (_activeController.text.isNotEmpty) {
        _activeController.text = _activeController.text.substring(0, _activeController.text.length - 1);
      }
    } else if (key == 'SPACE') {
      _activeController.text += ' ';
    } else if (key == 'SHIFT') {
      setState(() => _isShift = !_isShift);
    } else if (key == 'DONE' || key == 'SEARCH') {
      widget.onContinue();
    } else {
      _activeController.text += _isShift ? key.toUpperCase() : key.toLowerCase();
    }
    setState(() {});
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

                        // Title & Subtitle
                        Text(
                          'Retrieve Reservation',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: isMobile ? 32.0 : 48.0,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 12.0),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 600),
                          child: Text(
                            'Please provide your booking details or scan your reservation QR code to begin your personalized check-in experience.',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 14.0,
                              color: AppTheme.onSurfaceVariant,
                              height: 1.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),

                        const SizedBox(height: 36.0),

                        // Inputs Box
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 720),
                          child: Row(
                            children: [
                              Expanded(
                                child: _buildInputField(
                                  label: 'BOOKING NUMBER / SCAN QR',
                                  controller: _bookingController,
                                  index: 0,
                                  icon: Icons.qr_code_scanner,
                                ),
                              ),
                              const SizedBox(width: 20.0),
                              Expanded(
                                child: _buildInputField(
                                  label: 'PHONE NUMBER / LAST NAME',
                                  controller: _lastNameController,
                                  index: 1,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 32.0),

                        // On-Screen Virtual Keyboard
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 720),
                          child: _buildVirtualKeyboard(),
                        ),

                        const SizedBox(height: 40.0),

                        // Search Reservation Button
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 420),
                          child: ElevatedButton.icon(
                            onPressed: widget.onContinue,
                            icon: const Icon(Icons.arrow_forward, color: Colors.white, size: 18.0),
                            label: Text(
                              'SEARCH RESERVATION',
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

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required int index,
    IconData? icon,
  }) {
    final bool isActive = _activeFieldIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _activeFieldIndex = index),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.hankenGrotesk(
              fontSize: 10.0,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              color: AppTheme.primary,
            ),
          ),
          const SizedBox(height: 8.0),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
            decoration: BoxDecoration(
              color: const Color(0xFFE5A995).withValues(alpha: isActive ? 0.35 : 0.15),
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(
                color: isActive ? AppTheme.goldAccent : AppTheme.roseGold.withValues(alpha: 0.4),
                width: isActive ? 1.5 : 1.0,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    enabled: false,
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 18.0,
                      color: AppTheme.onSurface,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
                if (icon != null)
                  Icon(icon, color: AppTheme.goldAccent, size: 20.0),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVirtualKeyboard() {
    final List<List<String>> rows = [
      ['1', '2', '3', '4', '5', '6', '7', '8', '9', '0'],
      ['Q', 'W', 'E', 'R', 'T', 'Y', 'U', 'I', 'O', 'P'],
      ['A', 'S', 'D', 'F', 'G', 'H', 'J', 'K', 'L'],
      ['SHIFT', 'Z', 'X', 'C', 'V', 'B', 'N', 'M', 'BACK'],
      ['123', 'SPACE', '.COM'],
    ];

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: AppTheme.roseGold.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: rows.map((row) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: row.map((key) => _buildKeyBtn(key)).toList(),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildKeyBtn(String key) {
    final bool isWide = key == 'SPACE' || key == 'SHIFT' || key == '.COM' || key == '123' || key == 'BACK';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3.0),
      child: InkWell(
        onTap: () => _onKeyPress(key),
        borderRadius: BorderRadius.circular(6.0),
        child: Container(
          height: 48.0,
          padding: EdgeInsets.symmetric(horizontal: isWide ? 16.0 : 12.0),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppTheme.roseGold.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(6.0),
            border: Border.all(color: AppTheme.roseGold.withValues(alpha: 0.4)),
          ),
          child: key == 'BACK'
              ? const Icon(Icons.backspace_outlined, size: 18.0, color: AppTheme.onSurface)
              : Text(
                  _isShift ? key.toUpperCase() : key,
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.onSurface,
                  ),
                ),
        ),
      ),
    );
  }
}
