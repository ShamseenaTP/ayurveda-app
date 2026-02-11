import 'package:ayurvedha/controllers/patient_list_controller.dart';
import 'package:ayurvedha/data/models/treatment_list_model.dart';
import 'package:ayurvedha/presentation/widgets/common_dropdown_field.dart';
import 'package:ayurvedha/presentation/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddTreatmentBottomSheet extends StatefulWidget {
  final Treatment? treatment;
  final int? male;
  final int? female;
  final Function(Treatment treatment, int male, int female) onSave;

  const AddTreatmentBottomSheet({
    super.key,
    this.treatment,
    this.male,
    this.female,
    required this.onSave,
  });

  @override
  State<AddTreatmentBottomSheet> createState() =>
      _AddTreatmentBottomSheetState();
}

class _AddTreatmentBottomSheetState extends State<AddTreatmentBottomSheet> {
  Treatment? _selectedTreatment;
  late int _maleCount;
  late int _femaleCount;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _selectedTreatment = widget.treatment;
    _maleCount = widget.male ?? 0;
    _femaleCount = widget.female ?? 0;
  }

  void incrementMale() => setState(() => _maleCount++);
  void decrementMale() => setState(() {
    if (_maleCount > 0) _maleCount--;
  });

  void incrementFemale() => setState(() => _femaleCount++);
  void decrementFemale() => setState(() {
    if (_femaleCount > 0) _femaleCount--;
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Consumer<PatientListController>(
        builder: (context, patientListController, child) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 16,
            left: 20,
            right: 20,
            top: 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 5,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const Text(
                'Choose Treatment',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              CommonDropdownField<Treatment>(
                label: '',
                hintText: 'Choose preferred treatment',
                validator: (value) {
                  if (value == null) {
                    return 'Please select a treatment';
                  }
                  return null;
                },
                value: _selectedTreatment,
                items: patientListController.treatments,
                itemBuilder: (treatment) => Text(
                  treatment.name ?? 'Unnamed',
                  style: const TextStyle(fontSize: 16, color: Colors.black),
                ),
                onChanged: (value) {
                  setState(() => _selectedTreatment = value);
                },
              ),
              const SizedBox(height: 28),
              const Text(
                'Add Patients',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Expanded(
                    flex: 2,
                    child: Text('Male', style: TextStyle(fontSize: 15)),
                  ),
                  buildCircleButton(
                    icon: Icons.remove,
                    onPressed: decrementMale,
                    color: Colors.green,
                  ),
                  Container(
                    width: 60,
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      '$_maleCount',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  buildCircleButton(
                    icon: Icons.add,
                    onPressed: incrementMale,
                    color: Colors.green,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Expanded(
                    flex: 2,
                    child: Text('Female', style: TextStyle(fontSize: 15)),
                  ),
                  buildCircleButton(
                    icon: Icons.remove,
                    onPressed: decrementFemale,
                    color: Colors.green,
                  ),
                  Container(
                    width: 60,
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      '$_femaleCount',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  buildCircleButton(
                    icon: Icons.add,
                    onPressed: incrementFemale,
                    color: Colors.green,
                  ),
                ],
              ),
              const SizedBox(height: 32),
              CustomButton(
                title: 'Save',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    widget.onSave(
                      _selectedTreatment!,
                      _maleCount,
                      _femaleCount,
                    );
                    Navigator.pop(context);
                  }
                },
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCircleButton({
    required IconData icon,
    required VoidCallback onPressed,
    required Color color,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          shape: BoxShape.circle,
          border: Border.all(color: color, width: 1.5),
        ),
        child: Icon(icon, color: color, size: 22),
      ),
    );
  }
}
