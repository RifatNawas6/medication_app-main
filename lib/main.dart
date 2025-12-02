import 'dart:convert';

import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mtt_care_giver_assistant/bloc/add_medication/add_medication_bloc.dart';
import 'package:mtt_care_giver_assistant/bloc/profile_setup/profile_setup_bloc.dart';
import 'package:mtt_care_giver_assistant/presentation/profile_setup/profile_setup.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

import '../core/app_export.dart';
import '../widgets/custom_error_widget.dart';

// BLoCs
import 'bloc/home_dashboard/home_dashboard_bloc.dart';
import 'bloc/notification/notification_bloc.dart';
import 'bloc/profile_setup/profile_setup_event.dart';
import 'bloc/splash/splash_bloc.dart';
import 'bloc/splash/splash_event.dart';
import 'bloc/user_profile/user_profile_bloc.dart';
import 'bloc/user_profile/user_profile_event.dart';

import 'bloc/language/language_bloc.dart';

import 'bloc/pedometer/pedometer_bloc.dart';
import 'bloc/pedometer/pedometer_event.dart';

import 'bloc/medication/medication_bloc.dart';
import 'bloc/medication/medication_event.dart';

// Services
import 'repositories/medication_repository.dart';
import 'repositories/pedometer_repository.dart';
import 'services/local/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  WidgetsBinding.instance.addObserver(_LifecycleObserver());

  // Initialize Firebase
  try {
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint('❌ Firebase init failed: $e');
  }

  // Initialize notifications
  try {
    final notificationService = NotificationService.getInstance();

    await AndroidAlarmManager.initialize();
    await notificationService.askNotificationPermission();
    await notificationService.init();
  } catch (e) {
    debugPrint('❌ Notification init failed: $e');
  }

  // Global ErrorWidget
  ErrorWidget.builder = (FlutterErrorDetails details) {
    return CustomErrorWidget(errorDetails: details);
  };

  // Lock orientation
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => SplashBloc()..add(StartInitialization()),
        ),
        BlocProvider(
          create: (_) => ProfileSetupBloc()..add(LoadSavedProfile()),
          child: ProfileSetup(),
        ),

        BlocProvider(create: (_) => HomeDashboardBloc()),

        /// --------------------------
        /// USER PROFILE BLOC
        /// --------------------------
        BlocProvider(
          create: (_) => UserProfileBloc()..add(LoadUserProfileEvent()),
        ),

        /// --------------------------
        /// LANGUAGE BLOC
        /// --------------------------
        BlocProvider(
          create: (_) => LanguageBloc()..add(LoadLanguageEvent()),
        ),

        /// --------------------------
        /// PEDOMETER BLOC
        /// --------------------------
        BlocProvider(
          create: (_) => PedometerBloc(PedometerRepository())
            ..add(LoadStepGoal())
            ..add(StartTracking()),
        ),

        /// --------------------------
        /// MEDICATION BLOC
        /// --------------------------
        BlocProvider(
          create: (_) => MedicationBloc(MedicationRepository())
            ..add(LoadMedications())
            ..add(ScheduleMedicationNotifications()),
        ),
        BlocProvider(create: (_) => AddMedicationBloc()),
        BlocProvider(
          create: (_) => NotificationBloc(),
        ),
      ],
      child: Sizer(
        builder: (context, orientation, screenType) {
          return MaterialApp(
            navigatorKey: navigatorKey,
            title: 'mtt_care_giver_assistant',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.light,
            debugShowCheckedModeBanner: false,
            builder: (context, child) {
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: TextScaler.linear(1.0),
                ),
                child: child!,
              );
            },
            initialRoute: AppRoutes.initial,
            routes: AppRoutes.routes,
          );
        },
      ),
    );
  }
}

class _LifecycleObserver with WidgetsBindingObserver {
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state == AppLifecycleState.resumed) {
      final prefs = await SharedPreferences.getInstance();
      List<String> pending = prefs.getStringList("pending_notifications") ?? [];

      if (pending.isNotEmpty) {
        final bloc = BlocProvider.of<NotificationBloc>(
          navigatorKey.currentContext!,
        );

        for (var item in pending) {
          bloc.add(AddIncomingNotification(jsonDecode(item)));
        }

        // Clear after adding
        await prefs.remove("pending_notifications");
      }
    }
  }
}
