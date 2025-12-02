abstract class ProfileSetupEvent {}

class LoadSavedProfile extends ProfileSetupEvent {}

class SelectProfileType extends ProfileSetupEvent {
  final String type;
  SelectProfileType(this.type);
}

class UpdateFormData extends ProfileSetupEvent {
  final Map<String, dynamic> data;
  UpdateFormData(this.data);
}

class NextStep extends ProfileSetupEvent {}

class PreviousStep extends ProfileSetupEvent {}

class CompleteProfileSetup extends ProfileSetupEvent {}
