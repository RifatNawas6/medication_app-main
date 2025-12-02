part of 'language_bloc.dart';

abstract class LanguageEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadLanguageEvent extends LanguageEvent {}

class ToggleLanguageEvent extends LanguageEvent {}

class SetLanguageEvent extends LanguageEvent {
  final String languageCode;

  SetLanguageEvent(this.languageCode);

  @override
  List<Object?> get props => [languageCode];
}

class TranslateAllPagesEvent extends LanguageEvent {}
