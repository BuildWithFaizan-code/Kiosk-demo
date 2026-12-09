import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/bloc/checkin_bloc.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/bloc/checkin_event.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/pages/available_rooms_page.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/pages/balance_payment_page.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/pages/booking_retrieval_page.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/pages/checkin_complete_page.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/pages/guest_registration_page.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/pages/id_scan_page.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/pages/reservation_review_page.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/pages/room_selection_page.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/pages/secure_payment_page.dart';
import 'package:kiosksft_hotel/features/welcome/presentation/pages/welcome_page.dart';

enum CheckinStep {
  welcome,
  // Walk-In Flow
  walkinRegistration,
  walkinIdScan,
  walkinRoomSelection,
  walkinAvailableRooms,
  walkinSecurePayment,

  // Reservation Flow
  reservationRetrieval,
  reservationReview,
  reservationIdScan,
  reservationBalancePayment,

  complete,
}

class CheckinFlowPage extends StatefulWidget {
  const CheckinFlowPage({super.key});

  @override
  State<CheckinFlowPage> createState() => _CheckinFlowPageState();
}

class _CheckinFlowPageState extends State<CheckinFlowPage> {
  CheckinStep _currentStep = CheckinStep.welcome;

  void _goTo(CheckinStep step) {
    setState(() {
      _currentStep = step;
    });
  }

  @override
  Widget build(BuildContext context) {
    switch (_currentStep) {
      case CheckinStep.welcome:
        return WelcomePage(
          onActionSelected: (actionType) {
            context.read<CheckinBloc>().add(StartCheckinProcess(actionType));
            if (actionType.contains('RESERVATION')) {
              _goTo(CheckinStep.reservationRetrieval);
            } else {
              _goTo(CheckinStep.walkinRegistration);
            }
          },
        );

      // --- Walk-In Flow Steps ---
      case CheckinStep.walkinRegistration:
        return GuestRegistrationPage(
          onContinue: () => _goTo(CheckinStep.walkinIdScan),
          onBack: () => _goTo(CheckinStep.welcome),
        );
      case CheckinStep.walkinIdScan:
        return IdScanPage(
          onContinue: () => _goTo(CheckinStep.walkinRoomSelection),
          onBack: () => _goTo(CheckinStep.walkinRegistration),
        );
      case CheckinStep.walkinRoomSelection:
        return RoomSelectionPage(
          onContinue: () => _goTo(CheckinStep.walkinAvailableRooms),
          onBack: () => _goTo(CheckinStep.walkinIdScan),
        );
      case CheckinStep.walkinAvailableRooms:
        return AvailableRoomsPage(
          onContinue: () => _goTo(CheckinStep.walkinSecurePayment),
          onBack: () => _goTo(CheckinStep.walkinRoomSelection),
        );
      case CheckinStep.walkinSecurePayment:
        return SecurePaymentPage(
          onContinue: () => _goTo(CheckinStep.complete),
          onBack: () => _goTo(CheckinStep.walkinAvailableRooms),
        );

      // --- Reservation Flow Steps ---
      case CheckinStep.reservationRetrieval:
        return BookingRetrievalPage(
          onContinue: () => _goTo(CheckinStep.reservationReview),
          onBack: () => _goTo(CheckinStep.welcome),
        );
      case CheckinStep.reservationReview:
        return ReservationReviewPage(
          onContinue: () => _goTo(CheckinStep.reservationIdScan),
          onBack: () => _goTo(CheckinStep.reservationRetrieval),
        );
      case CheckinStep.reservationIdScan:
        return IdScanPage(
          onContinue: () => _goTo(CheckinStep.reservationBalancePayment),
          onBack: () => _goTo(CheckinStep.reservationReview),
        );
      case CheckinStep.reservationBalancePayment:
        return BalancePaymentPage(
          onContinue: () => _goTo(CheckinStep.complete),
          onBack: () => _goTo(CheckinStep.reservationIdScan),
        );

      case CheckinStep.complete:
        return CheckinCompletePage(
          onFinish: () => _goTo(CheckinStep.welcome),
        );
    }
  }
}
