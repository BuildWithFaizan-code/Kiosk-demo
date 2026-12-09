import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kiosksft_hotel/features/welcome/domain/repositories/welcome_repository.dart';
import 'package:kiosksft_hotel/features/welcome/presentation/bloc/welcome_event.dart';
import 'package:kiosksft_hotel/features/welcome/presentation/bloc/welcome_state.dart';

class WelcomeBloc extends Bloc<WelcomeEvent, WelcomeState> {
  final WelcomeRepository welcomeRepository;

  WelcomeBloc({required this.welcomeRepository}) : super(WelcomeInitial()) {
    on<WelcomeActionSelected>(_onActionSelected);
    on<LoadWelcomeLogs>(_onLoadLogs);
  }

  Future<void> _onActionSelected(
    WelcomeActionSelected event,
    Emitter<WelcomeState> emit,
  ) async {
    emit(WelcomeActionInProgress());
    try {
      // Log the action locally
      await welcomeRepository.logAction(event.actionType);
      
      // Emit success state with action details
      emit(WelcomeActionSuccess(event.actionType));
    } catch (e) {
      emit(WelcomeActionFailure(e.toString()));
    }
  }

  Future<void> _onLoadLogs(
    LoadWelcomeLogs event,
    Emitter<WelcomeState> emit,
  ) async {
    try {
      final logs = await welcomeRepository.getActionLogs();
      emit(WelcomeLogsLoaded(logs));
    } catch (e) {
      emit(WelcomeActionFailure(e.toString()));
    }
  }
}
