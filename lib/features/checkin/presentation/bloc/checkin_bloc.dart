import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kiosksft_hotel/features/checkin/domain/repositories/checkin_repository.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/bloc/checkin_event.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/bloc/checkin_state.dart';

class CheckinBloc extends Bloc<CheckinEvent, CheckinState> {
  final CheckinRepository checkinRepository;

  CheckinBloc({required this.checkinRepository}) : super(const CheckinState()) {
    on<StartCheckinProcess>(_onStartCheckinProcess);
    on<UpdateGuestRegistrationInfo>(_onUpdateGuestRegistrationInfo);
    on<IdScanCaptured>(_onIdScanCaptured);
    on<SelectRoomType>(_onSelectRoomType);
    on<ConfirmRoomSelection>(_onConfirmRoomSelection);
    on<AuthorizePayment>(_onAuthorizePayment);
    on<ResetCheckinFlow>(_onResetCheckinFlow);
  }

  Future<void> _onStartCheckinProcess(
    StartCheckinProcess event,
    Emitter<CheckinState> emit,
  ) async {
    emit(state.copyWith(checkinType: event.checkinType, isProcessing: true));
    try {
      final sessionId = await checkinRepository.saveCheckinSession({
        'status': 'IN_PROGRESS',
        'is_synced': 0,
      });
      emit(state.copyWith(sessionId: sessionId, isProcessing: false));
    } catch (e) {
      emit(state.copyWith(isProcessing: false, errorMessage: e.toString()));
    }
  }

  Future<void> _onUpdateGuestRegistrationInfo(
    UpdateGuestRegistrationInfo event,
    Emitter<CheckinState> emit,
  ) async {
    emit(state.copyWith(
      fullName: event.fullName,
      email: event.email,
      phone: event.phone,
    ));

    if (state.sessionId != null) {
      await checkinRepository.saveCheckinSession({
        'id': state.sessionId,
        'guest_name': event.fullName,
        'guest_email': event.email,
        'guest_phone': event.phone,
      });
    }
  }

  Future<void> _onIdScanCaptured(
    IdScanCaptured event,
    Emitter<CheckinState> emit,
  ) async {
    emit(state.copyWith(isIdScanned: true));
    if (state.sessionId != null) {
      await checkinRepository.saveCheckinSession({
        'id': state.sessionId,
        'id_scanned': 1,
      });
    }
  }

  Future<void> _onSelectRoomType(
    SelectRoomType event,
    Emitter<CheckinState> emit,
  ) async {
    emit(state.copyWith(
      selectedRoomName: event.roomName,
      roomRate: event.ratePerNight,
    ));
  }

  Future<void> _onConfirmRoomSelection(
    ConfirmRoomSelection event,
    Emitter<CheckinState> emit,
  ) async {
    emit(state.copyWith(
      selectedRoomName: event.roomName,
      selectedRoomFloor: event.floor,
      selectedRoomView: event.view,
      roomRate: event.rate,
    ));

    if (state.sessionId != null) {
      await checkinRepository.saveCheckinSession({
        'id': state.sessionId,
        'selected_room': event.roomName,
        'room_rate': event.rate,
      });
    }
  }

  Future<void> _onAuthorizePayment(
    AuthorizePayment event,
    Emitter<CheckinState> emit,
  ) async {
    emit(state.copyWith(isProcessing: true));
    try {
      emit(state.copyWith(
        paymentMethod: event.paymentMethod,
        totalAmount: event.amount,
        isProcessing: false,
      ));

      if (state.sessionId != null) {
        await checkinRepository.saveCheckinSession({
          'id': state.sessionId,
          'payment_method': event.paymentMethod,
          'total_amount': event.amount,
          'status': 'COMPLETED',
        });
      }
    } catch (e) {
      emit(state.copyWith(isProcessing: false, errorMessage: e.toString()));
    }
  }

  void _onResetCheckinFlow(
    ResetCheckinFlow event,
    Emitter<CheckinState> emit,
  ) {
    emit(const CheckinState());
  }
}
