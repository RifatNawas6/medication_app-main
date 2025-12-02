class HomeDashboardState {
  final int bottomNavIndex;
  final DateTime now;
  final bool isRefreshing;
  final bool showQuickLogSnack;

  const HomeDashboardState({
    this.bottomNavIndex = 0,
    required this.now,
    this.isRefreshing = false,
    this.showQuickLogSnack = false,
  });

  factory HomeDashboardState.initial() =>
      HomeDashboardState(now: DateTime.now());

  HomeDashboardState copyWith({
    int? bottomNavIndex,
    DateTime? now,
    bool? isRefreshing,
    bool? showQuickLogSnack,
  }) {
    return HomeDashboardState(
      bottomNavIndex: bottomNavIndex ?? this.bottomNavIndex,
      now: now ?? this.now,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      showQuickLogSnack: showQuickLogSnack ?? this.showQuickLogSnack,
    );
  }
}
