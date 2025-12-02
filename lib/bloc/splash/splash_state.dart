import 'package:equatable/equatable.dart';

class SplashState extends Equatable {
  final String loadingText;
  final bool isError;
  final bool isCompleted;

  const SplashState({
    this.loadingText = 'Initializing...',
    this.isError = false,
    this.isCompleted = false,
  });

  SplashState copyWith({
    String? loadingText,
    bool? isError,
    bool? isCompleted,
  }) {
    return SplashState(
      loadingText: loadingText ?? this.loadingText,
      isError: isError ?? this.isError,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  List<Object?> get props => [loadingText, isError, isCompleted];
}
