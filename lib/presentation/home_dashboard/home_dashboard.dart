import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mtt_care_giver_assistant/bloc/pedometer/pedometer_event.dart';
import 'package:mtt_care_giver_assistant/bloc/user_profile/user_profile_event.dart';
import 'package:mtt_care_giver_assistant/helper/date_time_helper.dart';
import 'package:sizer/sizer.dart';

import '../../bloc/home_dashboard/home_dashboard_bloc.dart';
import '../../bloc/home_dashboard/home_dashboard_event.dart';
import '../../bloc/home_dashboard/home_dashboard_state.dart';
import '../../bloc/medication/medication_bloc.dart';
import '../../bloc/medication/medication_event.dart';
import '../../bloc/medication/medication_state.dart';
import '../../bloc/notification/notification_bloc.dart';
import '../../bloc/pedometer/pedometer_bloc.dart';
import '../../bloc/user_profile/user_profile_bloc.dart';
import '../../bloc/user_profile/user_profile_state.dart';
import '../../core/app_export.dart';
import '../settings/settings.dart';
import 'widgets/quick_log_bottom_sheet_widget.dart';
import 'widgets/quick_log_buttons_widget.dart';
import 'widgets/steps_tracker_widget.dart';
import 'widgets/todays_medications_widget.dart';

class HomeDashboard extends StatefulWidget {
  const HomeDashboard({super.key});

  @override
  State<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<HomeDashboard>
    with WidgetsBindingObserver {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // page controller used for IndexedStack pages (kept local, not stateful UI)
    _pageController = PageController();

    // initialize home bloc ticker
    context.read<HomeDashboardBloc>().add(HomeInit());

    // initial domain loads (dispatch to domain blocs)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserProfileBloc>().add(LoadUserProfileEvent());
      context.read<MedicationBloc>().add(LoadMedications());
      context.read<PedometerBloc>().add(LoadStepGoal());
      context.read<PedometerBloc>().add(StartTracking());
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pageController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // reload medications when resumed
    if (state == AppLifecycleState.resumed) {
      context.read<MedicationBloc>().add(LoadMedications());
    }
  }

  void _openQuickLog(String type) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => QuickLogBottomSheetWidget(
        logType: type,
        onSave: (data) {
          context.read<HomeDashboardBloc>().add(QuickLogSaved(data));
        },
      ),
    );
  }

  Future<void> _onRefresh() async {
    // ask domain blocs to reload
    context.read<UserProfileBloc>().add(LoadUserProfileEvent());
    context.read<MedicationBloc>().add(LoadMedications());
    context.read<PedometerBloc>().add(LoadStepGoal());
    context.read<PedometerBloc>().add(StartTracking());

    // tell home bloc to show refresh animation/flag
    context.read<HomeDashboardBloc>().add(RefreshRequested());
    // optional small delay to let UI show refresh
    await Future.delayed(const Duration(milliseconds: 700));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeDashboardBloc, HomeDashboardState>(
      listener: (context, state) {
        if (state.showQuickLogSnack) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Quick log saved'),
              duration: Duration(seconds: 1),
            ),
          );
        }
      },
      child: BlocBuilder<HomeDashboardBloc, HomeDashboardState>(
        builder: (context, homeState) {
          return Scaffold(
              backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
              body: SafeArea(
                child: IndexedStack(
                  index: homeState.bottomNavIndex,
                  children: [
                    // HOME
                    _HomeTab(
                      now: homeState.now,
                      onRefresh: _onRefresh,
                      openQuickLog: _openQuickLog,
                    ),

                    // SETTINGS
                    SettingsScreen(),
                  ],
                ),
              ),
              bottomNavigationBar: BottomNavigationBar(
                currentIndex: homeState.bottomNavIndex,
                onTap: (index) {
                  if (index == 1) {
                    Navigator.pushNamed(context, AppRoutes.infoKnowledge);
                  } else if (index == 2) {
                    Navigator.pushNamed(context, AppRoutes.settings);
                  } else {
                    context
                        .read<HomeDashboardBloc>()
                        .add(ChangeBottomNavIndex(index));
                  }
                },
                type: BottomNavigationBarType.fixed,
                backgroundColor: AppTheme.lightTheme.colorScheme.surface,
                selectedItemColor: AppTheme.lightTheme.colorScheme.primary,
                unselectedItemColor:
                    AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                elevation: 8,
                items: [
                  BottomNavigationBarItem(
                    icon: CustomIconWidget(
                      iconName: 'home',
                      color: homeState.bottomNavIndex == 0
                          ? AppTheme.lightTheme.colorScheme.primary
                          : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      size: 24,
                    ),
                    label: 'Home',
                  ),
                  BottomNavigationBarItem(
                    icon: CustomIconWidget(
                      iconName: 'assessment',
                      color: homeState.bottomNavIndex == 1
                          ? AppTheme.lightTheme.colorScheme.primary
                          : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      size: 24,
                    ),
                    label: 'Insights',
                  ),
                  BottomNavigationBarItem(
                    icon: CustomIconWidget(
                      iconName: 'settings',
                      color: homeState.bottomNavIndex == 2
                          ? AppTheme.lightTheme.colorScheme.primary
                          : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      size: 24,
                    ),
                    label: 'Settings',
                  ),
                ],
              ),
              floatingActionButton: GestureDetector(
                onLongPress: () => _openSetReminderForm(),
                child: FloatingActionButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.addNewMedication),
                  backgroundColor: Colors.red,
                  child: CustomIconWidget(
                    iconName: 'medication',
                    color: AppTheme.lightTheme.colorScheme.onPrimary,
                    size: 30,
                  ),
                ),
              ));
        },
      ),
    );
  }

  void _openSetReminderForm() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return MedicationReminderForm(
          onSave: (reminderData) {
            context
                .read<MedicationBloc>()
                .add(SetMedicationReminder(reminderData));
          },
        );
      },
    );
  }
}

// HomeTab
class _HomeTab extends StatelessWidget {
  final DateTime now;
  final Future<void> Function() onRefresh;
  final void Function(String) openQuickLog;

  const _HomeTab({
    required this.now,
    required this.onRefresh,
    required this.openQuickLog,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: RefreshIndicator(
        onRefresh: onRefresh,
        color: AppTheme.lightTheme.colorScheme.primary,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Test schedule button (keeps from your original)

              // Header (profile + greeting)
              BlocBuilder<UserProfileBloc, UserProfileState>(
                builder: (context, profileState) {
                  final userProfile = profileState.userProfile;
                  return Container(
                    decoration: BoxDecoration(
                      color: AppTheme.lightTheme.colorScheme.surface,
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.shadowLight,
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 16,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                          ),
                          child: ClipOval(
                            child: userProfile.imagePath != null
                                ? Image.file(
                                    File(userProfile.imagePath!),
                                    fit: BoxFit.cover,
                                  )
                                : CachedNetworkImage(
                                    imageUrl:
                                        "https://images.pexels.com/photos/28077813/pexels-photo-28077813.jpeg",
                                    fit: BoxFit.cover,
                                  ),
                          ),
                        ),
                        SizedBox(
                          width: 12,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${_greeting(now)}, ${userProfile.name}',
                                style: AppTheme
                                    .lightTheme.textTheme.headlineSmall
                                    ?.copyWith(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600),
                              ),
                              Text(
                                DateTimeHelper.formatFullDayMonthYear(
                                    DateTime.now()),
                                style: AppTheme.lightTheme.textTheme.bodyMedium
                                    ?.copyWith(
                                  color: AppTheme
                                      .lightTheme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        BlocBuilder<NotificationBloc, NotificationState>(
                          builder: (context, state) {
                            return Stack(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    Navigator.pushNamed(
                                        context, "/notification-screen");
                                  },
                                  icon: Icon(
                                    Icons.notifications,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                ),
                                if (state.unreadCount > 0)
                                  Positioned(
                                    right: 8,
                                    top: 8,
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: BoxDecoration(
                                        color: Colors.red,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Text(
                                        state.unreadCount.toString(),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          },
                        )

                        // ProfileSwitcherWidget(
                        //   onProfileSettingsTap: () =>
                        //       Navigator.pushNamed(context, AppRoutes.settings),
                        // ),
                      ],
                    ),
                  );
                },
              ),

              SizedBox(height: 10),
              // Today's medications (read from MedicationBloc state)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: BlocBuilder<MedicationBloc, MedicationState>(
                  builder: (context, medState) {
                    final meds = medState.medications;
                    final today = DateTime.now();
                    final List<Map<String, dynamic>> todaysMedications = [];

                    for (final medication in meds) {
                      // ----------- CASE 1: SIMPLE REMINDER (From MedicationReminderForm) -----------
                      final isSimpleReminder = medication.containsKey('hour') &&
                          medication.containsKey('minute') &&
                          !medication.containsKey('timeSlots');

                      if (isSimpleReminder) {
                        final time =
                            '${medication['hour'].toString().padLeft(2, '0')}:${medication['minute'].toString().padLeft(2, '0')}';

                        // Check if this simple reminder has been taken
                        final isTaken = medication['taken'] == true;

                        todaysMedications.add({
                          'id': DateTime.now().millisecondsSinceEpoch,
                          'name': medication['name'],
                          'dosage': '1',
                          'medicineType': 'Medicine',
                          'taken': isTaken,
                          'isOverdue': false,
                          'time': time,
                          'timeSlot': 'Custom',
                        });

                        continue;
                      }

                      // ----------- CASE 2: NORMAL MEDICATION ENTRY (with startDate/endDate) -----------

                      final startDate = DateTime.parse(medication['startDate']);
                      final endDate = DateTime.parse(medication['endDate']);

                      final isActiveToday = startDate
                              .isBefore(today.add(const Duration(days: 1))) &&
                          endDate
                              .isAfter(today.subtract(const Duration(days: 1)));

                      if (!isActiveToday) continue;

                      for (final timeSlot
                          in (medication['timeSlots'] as List)) {
                        String timeDisplay = '00:00';

                        if (medication['customTimes'] != null &&
                            medication['customTimes'][timeSlot] != null) {
                          timeDisplay = medication['customTimes'][timeSlot];
                        } else {
                          const defaultTimes = {
                            'Morning': '08:00',
                            'Afternoon': '13:00',
                            'Evening': '18:00',
                            'Night': '22:00',
                          };
                          timeDisplay = defaultTimes[timeSlot] ?? '00:00';
                        }

                        // Check if this time slot has been taken
                        bool isTaken = false;
                        if (medication['takenSlots'] != null &&
                            medication['takenSlots'] is Map) {
                          isTaken = medication['takenSlots'][timeSlot] == true;
                        }

                        todaysMedications.add({
                          'id': medication['id'],
                          'name': medication['name'],
                          'dosage': medication['dosage'],
                          'medicineType': medication['medicineType'],
                          'taken': isTaken,
                          'isOverdue': false,
                          'time': timeDisplay,
                          'timeSlot': timeSlot,
                        });
                      }
                    }

                    // Filter out medications that have been taken
                    final filteredMedications = todaysMedications
                        .where((med) => !(med['taken'] ?? false))
                        .toList();

                    return TodaysMedicationsWidget(
                      medications: filteredMedications,
                      onMedicationStatusChanged: (med, taken) {
                        if (taken) {
                          // Update the medication status in the bloc
                          context.read<MedicationBloc>().add(
                                UpdateMedicationStatus(
                                  med['id'],
                                  taken: true,
                                  timeSlot: med['timeSlot']
                                )
                              );
                        }
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text(
                                  '${med['name']} marked as ${taken ? 'taken' : 'skipped'}'),
                              duration: const Duration(seconds: 1)),
                        );
                      },
                    );
                  },
                ),
              ),

              SizedBox(height: 2.h),

              // Steps tracker widget (reads from PedometerBloc)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: StepsTrackerWidget(
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.dailyStepTracker),
                ),
              ),

              SizedBox(height: 2.h),

              // Quick log buttons
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: QuickLogButtonsWidget(onQuickLog: openQuickLog),
              ),

              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }

  // small helpers replicated to keep this widget self-contained
  String _greeting(DateTime now) {
    final hour = now.hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    if (hour >= 20) return 'Good Night';
    return 'Good Evening';
  }
}

// // Insights tab widget
// class _InsightsTab extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           CustomIconWidget(
//               iconName: 'assessment',
//               color: AppTheme.lightTheme.colorScheme.primary,
//               size: 64),
//           SizedBox(height: 2.h),
//           Text('Insights',
//               style: AppTheme.lightTheme.textTheme.headlineMedium
//                   ?.copyWith(fontWeight: FontWeight.w600)),
//           SizedBox(height: 1.h),
//           Text('View your health insights and analytics',
//               textAlign: TextAlign.center,
//               style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
//                   color: AppTheme.lightTheme.colorScheme.onSurfaceVariant)),
//         ],
//       ),
//     );
//   }
// }

class MedicationReminderForm extends StatefulWidget {
  final Function(Map<String, dynamic>) onSave;

  const MedicationReminderForm({super.key, required this.onSave});

  @override
  State<MedicationReminderForm> createState() => _MedicationReminderFormState();
}

class _MedicationReminderFormState extends State<MedicationReminderForm> {
  final TextEditingController _medicineName = TextEditingController();
  TimeOfDay? _selectedTime;
  String repeat = "Daily";

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20,
        right: 20,
        top: 25,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("Set Medication Reminder",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

          SizedBox(height: 15),

          // Medicine name
          TextField(
            controller: _medicineName,
            decoration: InputDecoration(
                labelText: "Medicine Name", border: OutlineInputBorder()),
          ),

          SizedBox(height: 12),

          // Pick time
          ListTile(
            title: Text(
              _selectedTime == null
                  ? "Select Time"
                  : _selectedTime!.format(context),
            ),
            trailing: Icon(Icons.access_time),
            onTap: () async {
              final time = await showTimePicker(
                context: context,
                initialTime: TimeOfDay.now(),
              );
              if (time != null) setState(() => _selectedTime = time);
            },
          ),

          SizedBox(height: 12),

          // Repeat Dropdown
          DropdownButtonFormField<String>(
            initialValue: repeat,
            items: ["Daily", "Weekly", "Monthly"]
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (v) => setState(() => repeat = v!),
            decoration: InputDecoration(border: OutlineInputBorder()),
          ),

          SizedBox(height: 20),

          // Save button
          ElevatedButton(
            onPressed: () {
              if (_medicineName.text.isEmpty || _selectedTime == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Please fill all fields")),
                );
                return;
              }

              final now = DateTime.now();

              final data = {
                'id': DateTime.now().millisecondsSinceEpoch,
                'name': _medicineName.text,
                'dosage': '1',
                'medicineType': 'Tablet',

                // FIXED: Convert DateTime → String
                'startDate': now.toIso8601String(),
                'endDate': now.add(Duration(days: 365)).toIso8601String(),

                'timeSlots': ['Custom'],
                'customTimes': {
                  'Custom':
                      '${_selectedTime!.hour.toString().padLeft(2, '0')}:${_selectedTime!.minute.toString().padLeft(2, '0')}',
                },
              };

              widget.onSave(data);
              Navigator.pop(context);
            },
            child: const Text("Save Reminder"),
          ),

          SizedBox(height: 20),
        ],
      ),
    );
  }
}
