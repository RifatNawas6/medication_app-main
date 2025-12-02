import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_dashboard_event.dart';
import 'home_dashboard_state.dart';

class _ClearQuickLogSnack extends HomeDashboardEvent {}

class HomeDashboardBloc extends Bloc<HomeDashboardEvent, HomeDashboardState> {
  Timer? _ticker;

  HomeDashboardBloc() : super(HomeDashboardState.initial()) {
    on<HomeInit>(_onInit);
    on<HomeTick>(_onTick);
    on<ChangeBottomNavIndex>(_onChangeIndex);
    on<RefreshRequested>(_onRefresh);
    on<QuickLogSaved>(_onQuickLogSaved);
    on<_ClearQuickLogSnack>(
        (event, emit) => emit(state.copyWith(showQuickLogSnack: false)));
  }

  Future<void> _onInit(HomeInit event, Emitter emit) async {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      add(HomeTick(DateTime.now()));
    });
    emit(state.copyWith(now: DateTime.now()));
  }

  void _onTick(HomeTick event, Emitter emit) {
    emit(state.copyWith(now: event.now));
  }

  void _onChangeIndex(ChangeBottomNavIndex event, Emitter emit) {
    emit(state.copyWith(bottomNavIndex: event.index));
  }

  Future<void> _onRefresh(RefreshRequested event, Emitter emit) async {
    emit(state.copyWith(isRefreshing: true));
    await Future.delayed(const Duration(milliseconds: 700));
    emit(state.copyWith(isRefreshing: false));
  }

  void _onQuickLogSaved(QuickLogSaved event, Emitter emit) {
    emit(state.copyWith(showQuickLogSnack: true));
    Future.delayed(const Duration(milliseconds: 300), () {
      add(_ClearQuickLogSnack());
    });
  }

  @override
  Future<void> close() {
    _ticker?.cancel();
    return super.close();
  }
}
