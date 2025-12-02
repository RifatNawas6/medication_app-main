import 'dart:async';
import 'package:flutter/services.dart';
import 'package:pedometer/pedometer.dart';
import 'dart:math';

class PedometerService {
  static PedometerService? _instance;

  StreamSubscription<StepCount>? _stepSub;
  StreamSubscription<PedestrianStatus>? _statusSub;
  Timer? _fakeStepTimer;

  bool _isTracking = false;
  int _stepCount = 0;
  int _activeMinutes = 0;
  DateTime _lastUpdate = DateTime.now();

  List<int> _stepHistory = List.generate(24, (_) => 0);

  final _stepCountController = StreamController<int>.broadcast();
  final _pedestrianStatusController = StreamController<bool>.broadcast();
  final _stepHistoryController = StreamController<List<int>>.broadcast();

  bool _sensorAvailable = true;
  bool _usingFakeSteps = false;

  PedometerService._();
  static PedometerService getInstance() => _instance ??= PedometerService._();

  Stream<int> get stepCountStream => _stepCountController.stream;
  Stream<bool> get pedestrianStatusStream => _pedestrianStatusController.stream;
  Stream<List<int>> get stepHistoryStream => _stepHistoryController.stream;

  int get currentStepCount => _stepCount;
  int get activeMinutes => _activeMinutes;
  List<int> get stepHistory => List.unmodifiable(_stepHistory);
  bool get isTracking => _isTracking;

  Future<void> startTracking() async {
    if (_isTracking) return;

    // optimistic start
    _sensorAvailable = true;
    _usingFakeSteps = false;

    // run in a guarded zone to capture unexpected errors coming from native channel
    await runZonedGuarded(() async {
      // Attempt to get and listen to step count stream
      Stream<StepCount>? stepStream;
      try {
        stepStream = Pedometer.stepCountStream;
      } on PlatformException catch (e) {
        _handleNoSensor(e);
        stepStream = null;
      } catch (e) {
        _handleNoSensor(e);
        stepStream = null;
      }

      if (stepStream != null) {
        try {
          _stepSub = stepStream.listen(
            _onStepCount,
            onError: (error) {
              _handleStreamError(error, 'stepCount');
            },
            cancelOnError: true,
          );
        } catch (e) {
          // listen might throw synchronously on some platforms
          _handleNoSensor(e);
        }
      }

      // Attempt to get and listen to pedestrian status stream
      Stream<PedestrianStatus>? statusStream;
      try {
        statusStream = Pedometer.pedestrianStatusStream;
      } on PlatformException catch (e) {
        _handleNoSensor(e);
        statusStream = null;
      } catch (e) {
        _handleNoSensor(e);
        statusStream = null;
      }

      if (statusStream != null) {
        try {
          _statusSub = statusStream.listen(
            _onPedestrianStatus,
            onError: (error) {
              _handleStreamError(error, 'pedestrianStatus');
            },
            cancelOnError: true,
          );
        } catch (e) {
          _handleNoSensor(e);
        }
      }

      // if both streams are null or got cancelled due to errors, sensorAvailable will be false
      _isTracking = true;
    }, (error, stack) {
      // Any uncaught error inside zone lands here — ensure fallback is triggered
      _handleNoSensor(error);
    });

    // If plugin isn't available or threw, use fake steps fallback
    if (!_sensorAvailable) {
      _usingFakeSteps = true;
      _startFakeSteps();
      _isTracking = true;
    }
  }

  void _startFakeSteps() {
    final random = Random();
    _fakeStepTimer?.cancel();
    _fakeStepTimer = Timer.periodic(Duration(seconds: 5), (_) {
      int stepsToAdd = random.nextInt(5) + 1; // প্রতি 5 সেকেন্ডে 1-5 steps
      _stepCount += stepsToAdd;
      _stepCountController.add(_stepCount);

      // simulate walking every time
      _pedestrianStatusController.add(true);
      _updateActiveMinutes(true);
      _updateStepHistory();
    });
  }

  Future<void> stopTracking() async {
    try {
      await _stepSub?.cancel();
    } catch (_) {}
    _stepSub = null;

    try {
      await _statusSub?.cancel();
    } catch (_) {}
    _statusSub = null;

    _fakeStepTimer?.cancel();
    _fakeStepTimer = null;

    _isTracking = false;
  }

  void resetStepCount() {
    _stepCount = 0;
    _activeMinutes = 0;
    _stepHistory = List.generate(24, (_) => 0);
    _stepCountController.add(_stepCount);
    _pedestrianStatusController.add(false);
    _stepHistoryController.add(List.unmodifiable(_stepHistory));
  }

  void _onStepCount(StepCount event) {
    try {
      // defensive: event.steps should be non-null, but guard anyway
      final steps = (event.steps is int)
          ? event.steps
          : int.tryParse('${event.steps}') ?? 0;
      if (steps < 0) return;
      _stepCount = steps;
      _stepCountController.add(_stepCount);
      _updateStepHistory();
    } catch (e, st) {
      // don't let exceptions bubble out of listener
      print('Error in _onStepCount: $e\n$st');
    }
  }

  void _onPedestrianStatus(PedestrianStatus event) {
    try {
      final walking = event.status.toLowerCase() == 'walking';
      _pedestrianStatusController.add(walking);
      _updateActiveMinutes(walking);
    } catch (e, st) {
      print('Error in _onPedestrianStatus: $e\n$st');
    }
  }

  void _handleStreamError(dynamic error, String source) {
    // Streams may forward PlatformException or other types. If it's a platform exception,
    // treat it as "no sensor" and switch to fake steps.
    if (error is PlatformException) {
      print('PlatformException from $source stream: ${error.message}');
      _handleNoSensor(error);
    } else {
      // otherwise log and decide if you want to fallback
      print('Stream error from $source: $error');
    }
  }

  void _handleNoSensor([dynamic error]) {
    if (!_sensorAvailable) return;
    _sensorAvailable = false;

    // cancel subscriptions if any
    try {
      _stepSub?.cancel();
    } catch (_) {}
    _stepSub = null;

    try {
      _statusSub?.cancel();
    } catch (_) {}
    _statusSub = null;

    _isTracking = false;

    print("⚠️ No step sensor detected. Using fake steps. ${error ?? ''}");

    _stepCount = 0;
    _activeMinutes = 0;
    _stepHistory = List.generate(24, (_) => 0);
    _stepCountController.add(_stepCount);
    _pedestrianStatusController.add(false);
    _stepHistoryController.add(List.unmodifiable(_stepHistory));
  }

  void _updateActiveMinutes(bool isWalking) {
    if (!isWalking) {
      _lastUpdate = DateTime.now();
      return;
    }
    final now = DateTime.now();
    final diff = now.difference(_lastUpdate);
    if (diff.inSeconds >= 60) {
      _activeMinutes += diff.inMinutes > 0 ? diff.inMinutes : 1;
      _lastUpdate = now;
    }
  }

  void _updateStepHistory() {
    int hour = DateTime.now().hour;
    _stepHistory[hour] = _stepCount;
    _stepHistoryController.add(List.unmodifiable(_stepHistory));
  }

  Future<void> dispose() async {
    await stopTracking();
    await _stepCountController.close();
    await _pedestrianStatusController.close();
    await _stepHistoryController.close();
  }
}
