import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kiosksft_hotel/core/theme/app_theme.dart';
import 'package:kiosksft_hotel/core/widgets/ezinn_logo.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/bloc/checkin_bloc.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/bloc/checkin_event.dart';

class GuestRegistrationPage extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const GuestRegistrationPage({
    super.key,
    required this.onContinue,
    required this.onBack,
  });

  @override
  State<GuestRegistrationPage> createState() => _GuestRegistrationPageState();
}

class _GuestRegistrationPageState extends State<GuestRegistrationPage> {
  final TextEditingController _nameController = TextEditingController(text: 'Enter your full name');
  final TextEditingController _emailController = TextEditingController(text: 'example@elite.com');
  final TextEditingController _phoneController = TextEditingController(text: '+1 (555) 000-0000');
  
  int _activeFieldIndex = 0; // 0: Name, 1: Email, 2: Phone
  bool _isShift = false;

  TextEditingController get _activeController {
    if (_activeFieldIndex == 0) return _nameController;
    if (_activeFieldIndex == 1) return _emailController;
    return _phoneController;
  }

  void _onKeyPress(String key) {
    if (_activeController.text == 'Enter your full name' ||
        _activeController.text == 'example@elite.com' ||
        _activeController.text == '+1 (555) 000-0000') {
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
    } else if (key == 'DONE') {
      _submitForm();
    } else {
      _activeController.text += _isShift ? key.toUpperCase() : key.toLowerCase();
    }
    setState(() {});
  }

  void _submitForm() {
    context.read<CheckinBloc>().add(
          UpdateGuestRegistrationInfo(
            fullName: _nameController.text,
            email: _emailController.text,
            phone: _phoneController.text,
          ),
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
                        const SizedBox(height: 32.0),

                        // Input Form Cards
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 800),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildInputField(
                                label: 'FULL NAME',
                                controller: _nameController,
                                index: 0,
                              ),
                              const SizedBox(height: 24.0),
                              _buildInputField(
                                label: 'EMAIL ADDRESS',
                                controller: _emailController,
                                index: 1,
                              ),
                              const SizedBox(height: 24.0),
                              _buildInputField(
                                label: 'PHONE NUMBER',
                                controller: _phoneController,
                                index: 2,
                              ),
                              const SizedBox(height: 40.0),

                              // Continue Button
                              Center(
                                child: InkWell(
                                  onTap: _submitForm,
                                  borderRadius: BorderRadius.circular(8.0),
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(vertical: 20.0),
                                    decoration: BoxDecoration(
                                      color: AppTheme.emeraldJade,
                                      borderRadius: BorderRadius.circular(8.0),
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppTheme.emeraldJade.withValues(alpha: 0.3),
                                          blurRadius: 15.0,
                                          offset: const Offset(0, 4),
                                        )
                                      ],
                                    ),
                                    child: Center(
                                      child: Text(
                                        'CONTINUE TO ROOM SELECTION',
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
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 40.0),

                        // On-Screen Virtual Keyboard (Champagne & Rose Gold)
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 720),
                          child: _buildVirtualKeyboard(),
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
                    onTap: _submitForm,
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
              Icon(Icons.help_outline, color: AppTheme.primary),
              SizedBox(width: 16.0),
              Icon(Icons.info_outlined, color: AppTheme.primary),
              SizedBox(width: 16.0),
              Icon(Icons.home_outlined, color: AppTheme.primary),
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
              fontSize: 12.0,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.5,
              color: AppTheme.primary,
            ),
          ),
          const SizedBox(height: 8.0),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            decoration: BoxDecoration(
              color: const Color(0xFFE5A995).withValues(alpha: isActive ? 0.35 : 0.2),
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(
                color: isActive ? AppTheme.goldAccent : AppTheme.roseGold.withValues(alpha: 0.5),
                width: isActive ? 1.5 : 1.0,
              ),
            ),
            child: TextField(
              controller: controller,
              enabled: false,
              style: GoogleFonts.playfairDisplay(
                fontSize: 20.0,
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
        ],
      ),
    );
  }

  Widget _buildVirtualKeyboard() {
    final List<List<String>> rows = [
      ['Q', 'W', 'E', 'R', 'T', 'Y', 'U', 'I', 'O', 'P', 'BACK'],
      ['A', 'S', 'D', 'F', 'G', 'H', 'J', 'K', 'L'],
      ['SHIFT', 'Z', 'X', 'C', 'V', 'B', 'N', 'M', '.', 'DONE'],
      ['123', 'SPACE', '.COM'],
    ];

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: AppTheme.roseGold.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: rows.map((row) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: row.map((key) {
                return _buildKeyBtn(key);
              }).toList(),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildKeyBtn(String key) {
    final bool isDone = key == 'DONE';
    final bool isWide = key == 'SPACE' || key == 'SHIFT' || key == 'DONE' || key == '.COM' || key == '123';
    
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
            color: isDone
                ? AppTheme.emeraldJade
                : AppTheme.roseGold.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(6.0),
            border: Border.all(
              color: isDone ? AppTheme.emeraldJade : AppTheme.roseGold.withValues(alpha: 0.5),
            ),
          ),
          child: key == 'BACK'
              ? const Icon(Icons.backspace_outlined, size: 18.0, color: AppTheme.onSurface)
              : Text(
                  _isShift ? key.toUpperCase() : key,
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                    color: isDone ? Colors.white : AppTheme.onSurface,
                  ),
                ),
        ),
      ),
    );
  }
}
