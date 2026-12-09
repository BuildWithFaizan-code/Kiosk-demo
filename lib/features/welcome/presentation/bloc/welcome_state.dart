import 'package:equatable/equatable.dart';

abstract class WelcomeState extends Equatable {
  const WelcomeState();

  @override
  List<Object?> get props => [];
}

class WelcomeInitial extends WelcomeState {}

class WelcomeActionInProgress extends WelcomeState {}

class WelcomeActionSuccess extends WelcomeState {
  final String actionType;

  const WelcomeActionSuccess(this.actionType);

  @override
  List<Object?> get props => [actionType];
}

class WelcomeActionFailure extends WelcomeState {
  final String errorMessage;

  const WelcomeActionFailure(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}

class WelcomeLogsLoaded extends WelcomeState {
  final List<Map<String, dynamic>> logs;

  const WelcomeLogsLoaded(this.logs);

  @override
  List<Object?> get props => [logs];
}
