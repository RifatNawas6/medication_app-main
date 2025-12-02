import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../services/local/shared_preferences_service.dart';

part 'language_event.dart';
part 'language_state.dart';

class LanguageBloc extends Bloc<LanguageEvent, LanguageState> {
  LanguageBloc() : super(const LanguageState(currentLanguage: 'en')) {
    /// 🔥 Load saved language
    on<LoadLanguageEvent>(_loadLanguage);

    /// 🔥 Toggle language
    on<ToggleLanguageEvent>((event, emit) async {
      final newLang = state.currentLanguage == 'en' ? 'bn' : 'en';
      emit(state.copyWith(currentLanguage: newLang));

      final prefs = await SharedPreferencesService.getInstance();
      await prefs.saveLanguage(newLang);
    });

    /// 🔥 Set language directly
    on<SetLanguageEvent>((event, emit) async {
      emit(state.copyWith(currentLanguage: event.languageCode));

      final prefs = await SharedPreferencesService.getInstance();
      await prefs.saveLanguage(event.languageCode);
    });

    /// 🔥 Same as provider translateAllPages()
    on<TranslateAllPagesEvent>((event, emit) async {
      final newLang = state.currentLanguage == 'en' ? 'bn' : 'en';
      emit(state.copyWith(currentLanguage: newLang));

      final prefs = await SharedPreferencesService.getInstance();
      await prefs.saveLanguage(newLang);
    });
  }

  /// Helper method for widget-level translation
  String translate(String text, Map<String, String> translations) {
    if (state.currentLanguage == 'bn') {
      return translations[text] ?? text;
    }
    return text;
  }

  /// ------------------------------------------
  /// LOAD FROM SHARED PREF
  /// ------------------------------------------
  Future<void> _loadLanguage(
      LoadLanguageEvent event, Emitter<LanguageState> emit) async {
    final prefs = await SharedPreferencesService.getInstance();
    final savedLang = await prefs.getLanguage() ?? 'en';

    emit(state.copyWith(currentLanguage: savedLang));
  }
}
