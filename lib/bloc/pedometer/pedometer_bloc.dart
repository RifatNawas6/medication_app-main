import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'pedometer_event.dart';
import 'pedometer_state.dart';
import '../../repositories/pedometer_repository.dart';

class PedometerBloc extends Bloc<PedometerEvent, PedometerState> {
  final PedometerRepository repository;

  StreamSubscription<int>? _stepSub;
  StreamSubscription<bool>? _statusSub;
  StreamSubscription<List<int>>? _historySub;

  PedometerBloc(this.repository) : super(const PedometerState()) {
    on<StartTracking>(_startTracking);
    on<StopTracking>(_stopTracking);
    on<ResetSteps>(_resetSteps);

    on<UpdateStepCount>(_updateSteps);
    on<UpdateWalkingStatus>(_updateWalking);
    on<UpdateHistory>(_updateHistory);

    on<LoadStepGoal>(_loadGoal);
    on<SaveStepGoal>(_saveGoal);
  }

  // ------------------------------
  // Start Tracking
  // ------------------------------
  Future<void> _startTracking(StartTracking event, Emitter emit) async {
    emit(state.copyWith(isLoading: true));

    await repository.start();

    _stepSub = repository.stepStream.listen(
      (count) => add(UpdateStepCount(count)),
    );

    _statusSub = repository.walkingStream.listen(
      (isWalking) => add(UpdateWalkingStatus(isWalking)),
    );

    _historySub = repository.historyStream.listen(
      (hist) => add(UpdateHistory(hist)),
    );

    emit(state.copyWith(isTracking: true, isLoading: false));
  }

  // ------------------------------
  Future<void> _stopTracking(StopTracking event, Emitter emit) async {
    await repository.stop();
    await _stepSub?.cancel();
    await _statusSub?.cancel();
    await _historySub?.cancel();
    emit(state.copyWith(isTracking: false));
  }

  // ------------------------------
  void _resetSteps(ResetSteps event, Emitter emit) {
    emit(state.copyWith(
      stepCount: 0,
      activeMinutes: 0,
      stepHistory: List.generate(24, (_) => 0),
      lastUpdate: DateTime.now(),
    ));
  }

  // ------------------------------
  void _updateSteps(UpdateStepCount event, Emitter emit) {
    int newCount = event.steps;
    if (newCount < 0) return;

    if (newCount >= state.stepCount) {
      emit(state.copyWith(stepCount: newCount));
    }
  }

  // ------------------------------
  void _updateWalking(UpdateWalkingStatus event, Emitter emit) {
    final now = DateTime.now();
    final diff = now.difference(state.safeLastUpdate);

    if (event.isWalking && diff.inSeconds >= 60) {
      emit(state.copyWith(
        activeMinutes: state.activeMinutes + diff.inMinutes,
        lastUpdate: now,
      ));
    } else {
      emit(state.copyWith(lastUpdate: now));
    }
  }

  // ------------------------------
  void _updateHistory(UpdateHistory event, Emitter emit) {
    emit(state.copyWith(stepHistory: event.history));
  }

  // ------------------------------
  Future<void> _loadGoal(LoadStepGoal event, Emitter emit) async {
    final goal = await repository.getStepGoal();
    emit(state.copyWith(stepGoal: goal));
  }

  // ------------------------------
  Future<void> _saveGoal(SaveStepGoal event, Emitter emit) async {
    await repository.saveStepGoal(event.goal);
    emit(state.copyWith(stepGoal: event.goal));
  }
}
