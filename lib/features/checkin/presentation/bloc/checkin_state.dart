import 'package:equatable/equatable.dart';

class CheckinState extends Equatable {
  final int? sessionId;
  final String checkinType;
  final String fullName;
  final String email;
  final String phone;
  final bool isIdScanned;
  final String selectedRoomName;
  final String selectedRoomFloor;
  final String selectedRoomView;
  final double roomRate;
  final String paymentMethod;
  final double totalAmount;
  final String assignedSuite;
  final bool isProcessing;
  final String? errorMessage;

  const CheckinState({
    this.sessionId,
    this.checkinType = 'WALK-IN',
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.isIdScanned = false,
    this.selectedRoomName = 'Deluxe Room',
    this.selectedRoomFloor = '15th Floor',
    this.selectedRoomView = 'City View',
    this.roomRate = 540.0,
    this.paymentMethod = 'Credit or Debit Card',
    this.totalAmount = 16587.00,
    this.assignedSuite = 'Suite 402',
    this.isProcessing = false,
    this.errorMessage,
  });

  CheckinState copyWith({
    int? sessionId,
    String? checkinType,
    String? fullName,
    String? email,
    String? phone,
    bool? isIdScanned,
    String? selectedRoomName,
    String? selectedRoomFloor,
    String? selectedRoomView,
    double? roomRate,
    String? paymentMethod,
    double? totalAmount,
    String? assignedSuite,
    bool? isProcessing,
    String? errorMessage,
  }) {
    return CheckinState(
      sessionId: sessionId ?? this.sessionId,
      checkinType: checkinType ?? this.checkinType,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      isIdScanned: isIdScanned ?? this.isIdScanned,
      selectedRoomName: selectedRoomName ?? this.selectedRoomName,
      selectedRoomFloor: selectedRoomFloor ?? this.selectedRoomFloor,
      selectedRoomView: selectedRoomView ?? this.selectedRoomView,
      roomRate: roomRate ?? this.roomRate,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      totalAmount: totalAmount ?? this.totalAmount,
      assignedSuite: assignedSuite ?? this.assignedSuite,
      isProcessing: isProcessing ?? this.isProcessing,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        sessionId,
        checkinType,
        fullName,
        email,
        phone,
        isIdScanned,
        selectedRoomName,
        selectedRoomFloor,
        selectedRoomView,
        roomRate,
        paymentMethod,
        totalAmount,
        assignedSuite,
        isProcessing,
        errorMessage,
      ];
}
