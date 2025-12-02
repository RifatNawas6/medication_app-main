abstract class HomeDashboardEvent {}

class HomeInit extends HomeDashboardEvent {}

class HomeTick extends HomeDashboardEvent {
  final DateTime now;
  HomeTick(this.now);
}

class ChangeBottomNavIndex extends HomeDashboardEvent {
  final int index;
  ChangeBottomNavIndex(this.index);
}

class RefreshRequested extends HomeDashboardEvent {}

class QuickLogSaved extends HomeDashboardEvent {
  final Map<String, dynamic> data;
  QuickLogSaved(this.data);
}
