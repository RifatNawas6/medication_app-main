import '../../models/user_profile.dart';

abstract class UserProfileEvent {}

class LoadUserProfileEvent extends UserProfileEvent {}

class UpdateUserNameEvent extends UserProfileEvent {
  final String name;
  UpdateUserNameEvent(this.name);
}

class AddUserProfileEvent extends UserProfileEvent {
  final UserProfile profile;
  AddUserProfileEvent(this.profile);
}

class UpdateUserProfileEvent extends UserProfileEvent {
  final int index;
  final UserProfile profile;
  UpdateUserProfileEvent(this.index, this.profile);
}

class RemoveUserProfileEvent extends UserProfileEvent {
  final int index;
  RemoveUserProfileEvent(this.index);
}

class SwitchToProfileEvent extends UserProfileEvent {
  final int index;
  SwitchToProfileEvent(this.index);
}

class UpdateProfileImageEvent extends UserProfileEvent {}

class UpdateProfileImageFromPathEvent extends UserProfileEvent {
  final String path;
  UpdateProfileImageFromPathEvent(this.path);
}

class SetAvatarEvent extends UserProfileEvent {
  final String avatarName;
  SetAvatarEvent(this.avatarName);
}

class RemoveProfileImageEvent extends UserProfileEvent {}
