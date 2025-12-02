import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'splash_event.dart';
import 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc() : super(const SplashState()) {
    on<StartInitialization>(_onStart);
    on<RetryInitialization>(_onRetry);
  }

  Future<void> _onStart(
      StartInitialization event, Emitter<SplashState> emit) async {
    try {
      await _update(emit, 'Loading profiles...', 700);
      await _update(emit, 'Preparing medication data...', 500);
      await _update(emit, 'Setting up offline cache...', 500);

      await Future.delayed(const Duration(milliseconds: 300));

      emit(state.copyWith(isCompleted: true));
    } catch (_) {
      emit(state.copyWith(
        loadingText: 'Connection timeout. Tap to retry.',
        isError: true,
      ));
    }
  }

  Future<void> _update(Emitter<SplashState> emit, String text, int ms) async {
    emit(state.copyWith(loadingText: text, isError: false));
    await Future.delayed(Duration(milliseconds: ms));
  }

  Future<void> _onRetry(
      RetryInitialization event, Emitter<SplashState> emit) async {
    emit(state.copyWith(loadingText: 'Retrying...', isError: false));
    add(StartInitialization());
  }
}
