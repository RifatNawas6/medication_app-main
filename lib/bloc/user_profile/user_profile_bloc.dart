import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../models/user_profile.dart';
import '../../services/local/shared_preferences_service.dart';
import 'user_profile_event.dart';
import 'user_profile_state.dart';

class UserProfileBloc extends Bloc<UserProfileEvent, UserProfileState> {
  UserProfileBloc() : super(UserProfileState.initial()) {
    on<LoadUserProfileEvent>(_loadUserProfile);
    on<UpdateUserNameEvent>(_updateUserName);
    on<AddUserProfileEvent>(_addUserProfile);
    on<UpdateUserProfileEvent>(_updateUserProfile);
    on<RemoveUserProfileEvent>(_removeUserProfile);
    on<SwitchToProfileEvent>(_switchToProfile);
    on<UpdateProfileImageEvent>(_updateProfileImage);
    on<UpdateProfileImageFromPathEvent>(_updateProfileImageFromPath);
    on<SetAvatarEvent>(_setAvatar);
    on<RemoveProfileImageEvent>(_removeProfileImage);
  }

  // --------------------------------------------------------------
  Future<void> _loadUserProfile(
      LoadUserProfileEvent event, Emitter emit) async {
    emit(state.copyWith(isLoading: true));

    try {
      final prefs = await SharedPreferencesService.getInstance();

      // ----------- Load SETUP DATA if exists ------------
      final setupData = await prefs.getProfileSetupData();

      UserProfile loaded;

      if (setupData != null) {
        loaded = UserProfile(
          name: setupData["name"] ?? "User",
          age: setupData["age"],
          emergencyContact: setupData["emergencyContact"],
          medicalConditions: setupData["medicalConditions"],
          relationship: setupData["relationship"],
          imagePath: setupData["profileImage"],
          profileType: setupData["profileType"],
        );

        await prefs.saveUserProfile(loaded);
      } else {
        loaded = await prefs.getUserProfile();
      }

      final allProfiles = await prefs.getUserProfiles();

      emit(state.copyWith(
        userProfile: loaded,
        userProfiles: allProfiles.isEmpty ? [loaded] : allProfiles,
      ));
    } catch (e) {
      emit(state.copyWith(
        userProfile: UserProfile(name: "User"),
        userProfiles: [UserProfile(name: "User")],
      ));
    }

    emit(state.copyWith(isLoading: false));
  }

  // --------------------------------------------------------------
  Future<void> _updateUserName(UpdateUserNameEvent event, Emitter emit) async {
    if (event.name.trim().isEmpty) return;

    final updated = state.userProfile.copyWith(name: event.name.trim());
    emit(state.copyWith(userProfile: updated));

    final prefs = await SharedPreferencesService.getInstance();
    await prefs.saveProfileName(event.name.trim());
  }

  // --------------------------------------------------------------
  Future<void> _addUserProfile(AddUserProfileEvent event, Emitter emit) async {
    final updatedList = [...state.userProfiles, event.profile];
    emit(state.copyWith(userProfiles: updatedList));

    final prefs = await SharedPreferencesService.getInstance();
    await prefs.addUserProfile(event.profile);
  }

  // --------------------------------------------------------------
  Future<void> _updateUserProfile(
      UpdateUserProfileEvent event, Emitter emit) async {
    if (event.index < 0 || event.index >= state.userProfiles.length) return;

    final updatedList = [...state.userProfiles];
    updatedList[event.index] = event.profile;

    // Check if the updated profile is the current active profile
    final currentActiveProfile = state.userProfile;
    final isUpdatingCurrentProfile =
        updatedList[event.index].name == currentActiveProfile.name;

    if (isUpdatingCurrentProfile) {
      // Update both the list and the active profile
      emit(state.copyWith(
        userProfiles: updatedList,
        userProfile: event.profile, // Update the active profile
      ));
    } else {
      // Only update the list
      emit(state.copyWith(userProfiles: updatedList));
    }

    final prefs = await SharedPreferencesService.getInstance();
    await prefs.updateUserProfile(event.index, event.profile);
  }

  // --------------------------------------------------------------
  Future<void> _removeUserProfile(
      RemoveUserProfileEvent event, Emitter emit) async {
    if (event.index < 0 || event.index >= state.userProfiles.length) return;

    final updatedList = [...state.userProfiles]..removeAt(event.index);
    emit(state.copyWith(userProfiles: updatedList));

    final prefs = await SharedPreferencesService.getInstance();
    await prefs.removeUserProfile(event.index);
  }

  // --------------------------------------------------------------
  Future<void> _switchToProfile(
      SwitchToProfileEvent event, Emitter emit) async {
    if (event.index < 0 || event.index >= state.userProfiles.length) return;

    final newProfile = state.userProfiles[event.index];
    emit(state.copyWith(userProfile: newProfile));

    final prefs = await SharedPreferencesService.getInstance();
    await prefs.saveUserProfile(newProfile);
    await prefs.saveProfileName(newProfile.name);
    await prefs.saveProfileImagePath(newProfile.imagePath);
  }

  // --------------------------------------------------------------
  Future<void> _updateProfileImage(
      UpdateProfileImageEvent event, Emitter emit) async {
    final picker = ImagePicker();
    final XFile? img = await picker.pickImage(source: ImageSource.gallery);

    if (img != null) {
      add(UpdateProfileImageFromPathEvent(img.path));
    }
  }

  // --------------------------------------------------------------
  Future<void> _updateProfileImageFromPath(
      UpdateProfileImageFromPathEvent event, Emitter emit) async {
    final updated = state.userProfile.copyWith(imagePath: event.path);
    emit(state.copyWith(userProfile: updated));

    final prefs = await SharedPreferencesService.getInstance();
    await prefs.saveProfileImagePath(event.path);
  }

  // --------------------------------------------------------------
  Future<void> _setAvatar(SetAvatarEvent event, Emitter emit) async {
    final updated =
        state.userProfile.copyWith(imagePath: "avatar:${event.avatarName}");
    emit(state.copyWith(userProfile: updated));

    final prefs = await SharedPreferencesService.getInstance();
    await prefs.saveProfileImagePath("avatar:${event.avatarName}");
  }

  // --------------------------------------------------------------
  Future<void> _removeProfileImage(
      RemoveProfileImageEvent event, Emitter emit) async {
    final updated = state.userProfile.copyWith(imagePath: null);
    emit(state.copyWith(userProfile: updated));

    final prefs = await SharedPreferencesService.getInstance();
    await prefs.saveProfileImagePath(null);
  }
}
