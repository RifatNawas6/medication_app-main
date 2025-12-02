import '../services/local/pedometer_service.dart';
import '../services/local/shared_preferences_service.dart';

class PedometerRepository {
  final pedometerService = PedometerService.getInstance();

  Stream<int> get stepStream => pedometerService.stepCountStream;
  Stream<bool> get walkingStream => pedometerService.pedestrianStatusStream;
  Stream<List<int>> get historyStream => pedometerService.stepHistoryStream;

  Future<void> start() => pedometerService.startTracking();
  Future<void> stop() => pedometerService.stopTracking();

  Future<int> getStepGoal() async {
    final pref = await SharedPreferencesService.getInstance();
    return await pref.getStepGoal();
  }

  Future<void> saveStepGoal(int goal) async {
    final pref = await SharedPreferencesService.getInstance();
    return await pref.saveStepGoal(goal);
  }
}
