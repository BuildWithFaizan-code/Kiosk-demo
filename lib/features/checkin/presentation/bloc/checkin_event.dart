import 'package:equatable/equatable.dart';

abstract class CheckinEvent extends Equatable {
  const CheckinEvent();

  @override
  List<Object?> get props => [];
}

class StartCheckinProcess extends CheckinEvent {
  final String checkinType; // WALK-IN or RESERVATION
  const StartCheckinProcess(this.checkinType);

  @override
  List<Object?> get props => [checkinType];
}

class UpdateGuestRegistrationInfo extends CheckinEvent {
  final String fullName;
  final String email;
  final String phone;

  const UpdateGuestRegistrationInfo({
    required this.fullName,
    required this.email,
    required this.phone,
  });

  @override
  List<Object?> get props => [fullName, email, phone];
}

class IdScanCaptured extends CheckinEvent {}

class SelectRoomType extends CheckinEvent {
  final String roomName;
  final double ratePerNight;

  const SelectRoomType({
    required this.roomName,
    required this.ratePerNight,
  });

  @override
  List<Object?> get props => [roomName, ratePerNight];
}

class ConfirmRoomSelection extends CheckinEvent {
  final String roomName;
  final String floor;
  final String view;
  final double rate;

  const ConfirmRoomSelection({
    required this.roomName,
    required this.floor,
    required this.view,
    required this.rate,
  });

  @override
  List<Object?> get props => [roomName, floor, view, rate];
}

class AuthorizePayment extends CheckinEvent {
  final String paymentMethod;
  final double amount;

  const AuthorizePayment({
    required this.paymentMethod,
    required this.amount,
  });

  @override
  List<Object?> get props => [paymentMethod, amount];
}

class ResetCheckinFlow extends CheckinEvent {}
