import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mtt_care_giver_assistant/bloc/add_medication/add_medication_event.dart';

import '../../bloc/add_medication/add_medication_bloc.dart';
import '../../bloc/add_medication/add_medication_state.dart';
import '../../bloc/medication/medication_bloc.dart';
import '../../bloc/medication/medication_event.dart';

class AddMedicationScreen extends StatelessWidget {
  AddMedicationScreen({super.key});

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _dosageController = TextEditingController();

  final List<String> medicineTypes = [
    'Tablet',
    'Pill',
    'Liquid',
    'Injection',
    'Other'
  ];

  final Map<String, TimeOfDay> timeSlots = {
    'Morning': TimeOfDay(hour: 8, minute: 0),
    'Afternoon': TimeOfDay(hour: 13, minute: 0),
    'Evening': TimeOfDay(hour: 18, minute: 0),
    'Night': TimeOfDay(hour: 22, minute: 0),
  };

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AddMedicationBloc(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Add New Medication"),
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.black,
        ),
        body: BlocListener<AddMedicationBloc, AddMedicationState>(
          listener: (context, state) {
            // You can handle side effects here if needed
          },
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: BlocBuilder<AddMedicationBloc, AddMedicationState>(
              builder: (context, state) {
                final bloc = context.read<AddMedicationBloc>();

                return Form(
                  key: _formKey,
                  child: ListView(
                    children: [
                      BlocBuilder<AddMedicationBloc, AddMedicationState>(
                        builder: (context, addState) {
                          final bloc = context.read<AddMedicationBloc>();

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextFormField(
                                controller: _nameController,
                                decoration: const InputDecoration(
                                  labelText: "Medication Name",
                                  border: OutlineInputBorder(),
                                ),
                                onChanged: (v) =>
                                    bloc.add(UpdateMedicationName(v)),
                              ),

                              const SizedBox(height: 5),

                              // Show suggestions below the field
                              if (addState.medicineSuggestions.isNotEmpty)
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(6),
                                    border:
                                        Border.all(color: Colors.grey.shade300),
                                  ),
                                  child: Column(
                                    children:
                                        addState.medicineSuggestions.map((p) {
                                      return ListTile(
                                        dense: true,
                                        title: Text(p),
                                        onTap: () {
                                          _nameController.text = p;
                                          bloc.add(UpdateMedicationName(p));
                                          bloc.add(ClearSuggestions());
                                        },
                                      );
                                    }).toList(),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),

                      const SizedBox(height: 24),

                      // Dosage
                      TextFormField(
                        controller: _dosageController,
                        decoration: const InputDecoration(
                          labelText: "Dosage",
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (v) => bloc.add(UpdateDosage(v)),
                        validator: (v) =>
                            v == null || v.isEmpty ? "Required" : null,
                      ),

                      const SizedBox(height: 24),

                      // ▼ Medicine Type Dropdown
                      DropdownButtonFormField<String>(
                        initialValue: state.medicineType,
                        items: medicineTypes
                            .map((e) => DropdownMenuItem(
                                  value: e,
                                  child: Text(e),
                                ))
                            .toList(),
                        decoration: const InputDecoration(
                          labelText: "Medicine Type",
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (v) => bloc.add(UpdateMedicineType(v!)),
                      ),

                      const SizedBox(height: 24),

                      // ▼ Time Slot Selector
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ExpansionTile(
                            title: const Text("Select Time Slots"),
                            initiallyExpanded: state.isDosageTimesExpanded,
                            onExpansionChanged: (_) =>
                                bloc.add(ToggleDosageTimesSection()),
                            children: [
                              ListView(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                children: timeSlots.keys.map((slot) {
                                  final isSelected =
                                      state.selectedTimeSlots.contains(slot);
                                  final selectedTime = state.customTimes[slot];

                                  return ListTile(
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 2),
                                    leading: Checkbox(
                                      value: isSelected,
                                      onChanged: (_) {
                                        bloc.add(ToggleTimeSlot(slot));

                                        /// Selected হলেই TimePicker
                                        if (!isSelected) return;

                                        Future.microtask(() async {
                                          final picked = await showTimePicker(
                                            context: context,
                                            initialTime:
                                                selectedTime ?? TimeOfDay.now(),
                                          );

                                          if (picked != null) {
                                            bloc.add(
                                                SetCustomTime(slot, picked));
                                          }
                                        });
                                      },
                                    ),
                                    title: Text(slot),
                                    trailing: GestureDetector(
                                      onTap: !isSelected
                                          ? null
                                          : () async {
                                              final picked =
                                                  await showTimePicker(
                                                context: context,
                                                initialTime: selectedTime ??
                                                    TimeOfDay.now(),
                                              );

                                              if (picked != null) {
                                                bloc.add(SetCustomTime(
                                                    slot, picked));
                                              }
                                            },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 6),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(6),
                                          border: Border.all(
                                            color: isSelected
                                                ? Colors.blue
                                                : Colors.grey,
                                          ),
                                        ),
                                        child: Text(
                                          selectedTime != null
                                              ? selectedTime.format(context)
                                              : "Select",
                                          style: TextStyle(
                                            color: isSelected
                                                ? Colors.black
                                                : Colors.grey,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                              const SizedBox(height: 8),
                            ],
                          ),
                          if (state.selectedTimeSlots.isEmpty &&
                              state.isDosageTimesExpanded)
                            const Padding(
                              padding: EdgeInsets.only(left: 12, top: 8),
                              child: Text(
                                "⚠️ Please select at least one time slot",
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // ▼ Start / End Date
                      Row(
                        children: [
                          Expanded(
                            child: ListTile(
                              title: Text(
                                  "Start: ${state.startDate.toLocal().toString().split(' ')[0]}"),
                              trailing: const Icon(Icons.calendar_today),
                              onTap: () async {
                                final date = await showDatePicker(
                                  context: context,
                                  initialDate: state.startDate,
                                  firstDate: DateTime.now(),
                                  lastDate: DateTime.now()
                                      .add(const Duration(days: 365)),
                                );
                                if (date != null) {
                                  bloc.add(UpdateStartDate(date));
                                }
                              },
                            ),
                          ),
                          Expanded(
                            child: ListTile(
                              title: Text(
                                  "End: ${state.endDate.toLocal().toString().split(' ')[0]}"),
                              trailing: const Icon(Icons.calendar_today),
                              onTap: () async {
                                final date = await showDatePicker(
                                  context: context,
                                  initialDate: state.endDate,
                                  firstDate: state.startDate,
                                  lastDate: DateTime.now()
                                      .add(const Duration(days: 365)),
                                );
                                if (date != null) {
                                  bloc.add(UpdateEndDate(date));
                                }
                              },
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),

                      // ▼ Save Button
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            if (state.selectedTimeSlots.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                      "Please select at least one time slot"),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }

                            final now = DateTime.now();

                            final data = {
                              'id': now.millisecondsSinceEpoch,
                              'name': state.medicationName,
                              'dosage': state.dosage,
                              'medicineType': state.medicineType ?? "Tablet",

                              // Dates
                              'startDate': state.startDate.toIso8601String(),
                              'endDate': state.endDate.toIso8601String(),

                              // Time slots
                              'timeSlots': state.selectedTimeSlots,

                              // customTimes convert to HH:mm format
                              'customTimes': {
                                for (final entry in state.customTimes.entries)
                                  entry.key:
                                      "${entry.value.hour.toString().padLeft(2, '0')}:${entry.value.minute.toString().padLeft(2, '0')}"
                              },
                            };

                            debugPrint("💾 FINAL SAVED DATA → $data");
                            context
                                .read<MedicationBloc>()
                                .add(SetMedicationReminder(data));

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Medication saved successfully"),
                                backgroundColor: Colors.green,
                              ),
                            );

                            Navigator.pop(context, data);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Save Medication",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
