class ProfileSetupState {
  final int currentStep;
  final int totalSteps;
  final String? selectedProfileType;
  final Map<String, dynamic> formData;
  final bool isLoading;
  final String? errorMessage;
  final bool isCompleted;

  const ProfileSetupState({
    this.currentStep = 1,
    this.totalSteps = 2,
    this.selectedProfileType,
    this.formData = const {},
    this.isLoading = false,
    this.errorMessage,
    this.isCompleted = false,
  });

  ProfileSetupState copyWith({
    int? currentStep,
    int? totalSteps,
    String? selectedProfileType,
    Map<String, dynamic>? formData,
    bool? isLoading,
    String? errorMessage,
    bool? isCompleted,
  }) {
    return ProfileSetupState(
      currentStep: currentStep ?? this.currentStep,
      totalSteps: totalSteps ?? this.totalSteps,
      selectedProfileType: selectedProfileType ?? this.selectedProfileType,
      formData: formData ?? this.formData,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
