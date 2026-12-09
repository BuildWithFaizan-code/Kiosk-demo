import 'package:equatable/equatable.dart';

abstract class WelcomeEvent extends Equatable {
  const WelcomeEvent();

  @override
  List<Object?> get props => [];
}

class WelcomeActionSelected extends WelcomeEvent {
  final String actionType;

  const WelcomeActionSelected(this.actionType);

  @override
  List<Object?> get props => [actionType];
}

class LoadWelcomeLogs extends WelcomeEvent {}
