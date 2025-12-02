part of 'language_bloc.dart';

class LanguageState extends Equatable {
  final String currentLanguage;

  const LanguageState({required this.currentLanguage});

  LanguageState copyWith({String? currentLanguage}) {
    return LanguageState(
      currentLanguage: currentLanguage ?? this.currentLanguage,
    );
  }

  @override
  List<Object?> get props => [currentLanguage];
}
