import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/profile_setup/profile_setup_bloc.dart';
import '../../bloc/profile_setup/profile_setup_event.dart';
import '../../bloc/profile_setup/profile_setup_state.dart';
import '../../theme/app_theme.dart';
import './widgets/profile_form.dart';
import './widgets/profile_type_selector.dart';
import './widgets/progress_header.dart';

class ProfileSetup extends StatefulWidget {
  const ProfileSetup({super.key});

  @override
  State<ProfileSetup> createState() => _ProfileSetupState();
}

class _ProfileSetupState extends State<ProfileSetup> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProfileSetupBloc(),
      child: BlocListener<ProfileSetupBloc, ProfileSetupState>(
        listener: (context, state) {
          if (state.isCompleted) {
            Navigator.pushReplacementNamed(context, '/home-dashboard');
          } else {
            _pageController.animateToPage(
              state.currentStep - 1,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          }
        },
        child: BlocBuilder<ProfileSetupBloc, ProfileSetupState>(
          builder: (context, state) {
            final bloc = context.read<ProfileSetupBloc>();

            return Scaffold(
              backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
              body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    ProgressHeader(
                      currentStep: state.currentStep,
                      totalSteps: state.totalSteps,
                      onBackPressed: () => bloc.add(PreviousStep()),
                      onSkipPressed: () => Navigator.pushReplacementNamed(
                        context,
                        '/home-dashboard',
                      ),
                    ),

                    // ▌ PageView — controlled by Bloc
                    Expanded(
                      child: PageView(
                        controller: _pageController,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          _buildProfileTypeStep(context, state, bloc),
                          _buildProfileFormStep(context, state, bloc),
                        ],
                      ),
                    ),

                    _buildBottomActionBar(state, bloc),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProfileTypeStep(
      BuildContext context, ProfileSetupState state, ProfileSetupBloc bloc) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 2),
          Text(
            'Welcome to MTT Care Giver Assistant',
            style: AppTheme.lightTheme.textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          ProfileTypeSelector(
            selectedType: state.selectedProfileType,
            onTypeSelected: (type) => bloc.add(SelectProfileType(type)),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileFormStep(
      BuildContext context, ProfileSetupState state, ProfileSetupBloc bloc) {
    if (state.selectedProfileType == null) {
      return const Center(
        child: Text("Please select profile type first"),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(4),
      child: ProfileForm(
        profileType: state.selectedProfileType!,
        initialData: state.formData,
        onFormChanged: (data) {
          context.read<ProfileSetupBloc>().add(UpdateFormData(data));
        },
      ),
    );
  }

  Widget _buildBottomActionBar(ProfileSetupState state, ProfileSetupBloc bloc) {
    return Container(
      padding: const EdgeInsets.all(4),
      child: SafeArea(
        child: Row(
          children: [
            if (state.currentStep > 1)
              Expanded(
                child: OutlinedButton(
                  onPressed: () => bloc.add(PreviousStep()),
                  child: const Text('Previous'),
                ),
              ),
            if (state.currentStep > 1) const SizedBox(width: 4),

            // NEXT / COMPLETE
            Expanded(
              flex: 2,
              child: ElevatedButton(
                onPressed: state.currentStep == state.totalSteps
                    ? () => bloc.add(CompleteProfileSetup())
                    : () => bloc.add(NextStep()),
                child: Text(
                  state.currentStep == state.totalSteps
                      ? 'Complete Setup'
                      : 'Continue',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
