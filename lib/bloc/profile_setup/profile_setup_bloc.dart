import 'package:flutter_bloc/flutter_bloc.dart';

import '../../services/local/profile_prefs_service.dart';
import '../../services/local/shared_preferences_service.dart';
import 'profile_setup_event.dart';
import 'profile_setup_state.dart';

class ProfileSetupBloc extends Bloc<ProfileSetupEvent, ProfileSetupState> {
  ProfileSetupBloc() : super(const ProfileSetupState()) {
    /// Select profile type
    ///
    on<LoadSavedProfile>((event, emit) async {
      final saved = await ProfilePrefsService.loadProfile();
      if (saved != null) {
        emit(state.copyWith(
          selectedProfileType: saved["profileType"],
          formData: saved,
        ));
      }
    });

    on<SelectProfileType>((event, emit) {
      emit(state.copyWith(selectedProfileType: event.type));
    });

    /// Update form data
    on<UpdateFormData>((event, emit) {
      final updatedData = Map<String, dynamic>.from(state.formData)
        ..addAll(event.data);

      emit(state.copyWith(formData: updatedData));
    });

    /// Move to next step
    on<NextStep>((event, emit) {
      if (state.currentStep < state.totalSteps) {
        emit(state.copyWith(currentStep: state.currentStep + 1));
      }
    });

    /// Move to previous step
    on<PreviousStep>((event, emit) {
      if (state.currentStep > 1) {
        emit(state.copyWith(currentStep: state.currentStep - 1));
      }
    });

    /// Complete the setup
    on<CompleteProfileSetup>((event, emit) async {
      emit(state.copyWith(isLoading: true, errorMessage: null));

      try {
        final prefs = await SharedPreferencesService.getInstance();

        // ---------- Save Full Form Data -----------
        await prefs.saveProfileSetupData({
          "profileType": state.selectedProfileType,
          ...state.formData,
        });

        emit(state.copyWith(
          isLoading: false,
          isCompleted: true,
        ));
      } catch (e) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: "Something went wrong: $e",
        ));
      }
    });
  }
}
