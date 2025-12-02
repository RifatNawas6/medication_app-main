import 'package:equatable/equatable.dart';

abstract class PedometerEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class StartTracking extends PedometerEvent {}

class StopTracking extends PedometerEvent {}

class ResetSteps extends PedometerEvent {}

class UpdateStepCount extends PedometerEvent {
  final int steps;
  UpdateStepCount(this.steps);

  @override
  List<Object?> get props => [steps];
}

class UpdateWalkingStatus extends PedometerEvent {
  final bool isWalking;
  UpdateWalkingStatus(this.isWalking);

  @override
  List<Object?> get props => [isWalking];
}

class UpdateHistory extends PedometerEvent {
  final List<int> history;
  UpdateHistory(this.history);

  @override
  List<Object?> get props => [history];
}

class LoadStepGoal extends PedometerEvent {}

class SaveStepGoal extends PedometerEvent {
  final int goal;
  SaveStepGoal(this.goal);

  @override
  List<Object?> get props => [goal];
}
