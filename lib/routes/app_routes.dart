import 'package:flutter/material.dart';
import 'package:mtt_care_giver_assistant/presentation/notifications/alarm_notification_screen.dart';
import 'package:mtt_care_giver_assistant/presentation/notifications/notification_screen.dart';
import 'package:mtt_care_giver_assistant/presentation/settings/settings.dart';
import '../presentation/add_new_medication/add_new_medication.dart';
import '../presentation/daily_step_goal/daily_step_goal_screen.dart';
import '../presentation/daily_step_goal/daily_step_tracker_screen.dart';
import '../presentation/profile_setup/profile_setup.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/home_dashboard/home_dashboard.dart';
import '../presentation/welcome_screen/welcome_screen.dart';
import '../presentation/info_knowledge/info_knowledge.dart';

class AppRoutes {
  static const String initial = '/';
  static const String profileSetup = '/profile-setup';
  static const String editProfile = '/edit-profile';
  static const String settings = '/settings';
  static const String splash = '/splash-screen';
  static const String homeDashboard = '/home-dashboard';
  static const String welcome = '/welcome-screen';
  static const String addNewMedication = '/add-new-medication';
  static const String dailyStepGoal = '/daily-step-goal';
  static const String dailyStepTracker = '/daily-step-tracker';
  static const String infoKnowledge = '/info-knowledge';
  static const String notificationScreen = '/notification-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    profileSetup: (context) => const ProfileSetup(),
    // editProfile: (context) => const EditProfileScreen(),
    settings: (context) => const SettingsScreen(),
    splash: (context) => const SplashScreen(),
    homeDashboard: (context) => const HomeDashboard(),
    welcome: (context) => const WelcomeScreen(),
    addNewMedication: (context) => AddMedicationScreen(),
    dailyStepGoal: (context) => const DailyStepGoalScreen(),
    dailyStepTracker: (context) => const DailyStepTrackerScreen(),
    infoKnowledge: (context) => const InfoKnowledgeScreen(),
    notificationScreen: (context) => const NotificationScreen(),
    '/alarm-ringing': (context) => AlarmNotificationScreen(
      payload: ModalRoute.of(context)?.settings.arguments as String?,
    ),
  };
}
