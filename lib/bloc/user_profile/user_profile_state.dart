import '../../models/user_profile.dart';

class UserProfileState {
  final UserProfile userProfile;
  final List<UserProfile> userProfiles;
  final bool isLoading;

  const UserProfileState({
    required this.userProfile,
    required this.userProfiles,
    required this.isLoading,
  });

  UserProfileState copyWith({
    UserProfile? userProfile,
    List<UserProfile>? userProfiles,
    bool? isLoading,
  }) {
    return UserProfileState(
      userProfile: userProfile ?? this.userProfile,
      userProfiles: userProfiles ?? this.userProfiles,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  factory UserProfileState.initial() => UserProfileState(
        userProfile: UserProfile(name: "User"),
        userProfiles: [],
        isLoading: false,
      );
}
