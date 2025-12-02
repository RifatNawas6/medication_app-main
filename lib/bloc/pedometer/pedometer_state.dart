import 'package:equatable/equatable.dart';

class PedometerState extends Equatable {
  final int stepCount;
  final int stepGoal;
  final int activeMinutes;
  final bool isTracking;
  final bool isLoading;
  final List<int> stepHistory;
  final DateTime? lastUpdate;

  static const AVERAGE_STRIDE = 0.7;
  static const CALORIES_PER_STEP = 0.04;

  const PedometerState({
    this.stepCount = 0,
    this.stepGoal = 8000,
    this.activeMinutes = 0,
    this.isTracking = false,
    this.isLoading = false,
    this.stepHistory = const [],
    this.lastUpdate,
  });
  DateTime get safeLastUpdate => lastUpdate ?? DateTime(2025);

  double get distanceKm => (stepCount * AVERAGE_STRIDE) / 1000;
  int get caloriesBurned => (stepCount * CALORIES_PER_STEP).round();
  double get progress => stepGoal > 0 ? stepCount / stepGoal : 0;
  bool get goalReached => stepCount >= stepGoal;

  PedometerState copyWith({
    int? stepCount,
    int? stepGoal,
    int? activeMinutes,
    bool? isTracking,
    bool? isLoading,
    List<int>? stepHistory,
    DateTime? lastUpdate,
  }) {
    return PedometerState(
      stepCount: stepCount ?? this.stepCount,
      stepGoal: stepGoal ?? this.stepGoal,
      activeMinutes: activeMinutes ?? this.activeMinutes,
      isTracking: isTracking ?? this.isTracking,
      isLoading: isLoading ?? this.isLoading,
      stepHistory: stepHistory ?? this.stepHistory,
      lastUpdate: lastUpdate ?? this.lastUpdate,
    );
  }

  @override
  List<Object?> get props => [
        stepCount,
        stepGoal,
        activeMinutes,
        isTracking,
        isLoading,
        stepHistory,
        lastUpdate
      ];
}
