import 'package:ayurvedha/controllers/patient_list_controller.dart';
import 'package:ayurvedha/core/utils/app_colors.dart';
import 'package:ayurvedha/core/utils/pdf_service.dart';
import 'package:ayurvedha/data/models/branch_list_model.dart';
import 'package:ayurvedha/data/models/treatment_entry_model.dart';
import 'package:ayurvedha/presentation/screens/home/patient/add_treatment_bottom_sheet.dart';
import 'package:ayurvedha/presentation/screens/pdf/pdf_view.dart';
import 'package:ayurvedha/presentation/widgets/common_dropdown_field.dart';
import 'package:ayurvedha/presentation/widgets/common_text_field.dart';
import 'package:ayurvedha/presentation/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class AddPatientScreen extends StatefulWidget {
  const AddPatientScreen({super.key});

  @override
  State<AddPatientScreen> createState() => _AddPatientScreenState();
}

class _AddPatientScreenState extends State<AddPatientScreen> {
  Branches? _selectedLocation;
  Branches? _selectedBranch;
  String? _selectedPayment;
  DateTime? _selectedTreatmentDate;
  int? _selectedHour;
  int? _selectedMinute;

  final List<int> hours = List.generate(24, (index) => index);
  final List<int> minutes = List.generate(60, (index) => index);

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _totalController = TextEditingController();
  final _discountController = TextEditingController();
  final _advanceController = TextEditingController();
  final _balanceController = TextEditingController();
  final _treatmentDateController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final patientController = Provider.of<PatientListController>(
      context,
      listen: false,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      patientController.fetchTreatmentList();
      patientController.fetchBranchList();
      patientController.selectedTreatments.clear();
      patientController.selectedTreatments.clear();
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _totalController.dispose();
    _discountController.dispose();
    _advanceController.dispose();
    _balanceController.dispose();
    _treatmentDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pdfService = PdfService();

    return SafeArea(
      top: false,
      child: Consumer<PatientListController>(
        builder: (context, patientController, child) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: AppColors.iconColor),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              actions: [
                Padding(
                  padding: EdgeInsets.only(right: 16),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Icon(Icons.notifications_none, size: 30),
                      Positioned(
                        right: 4,
                        top: 3,

                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 1.5),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            body: patientController.isLoadingAll
                ? Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryColor,
                    ),
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        child: Text(
                          "Register",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Divider(height: 1),
                      SizedBox(height: 10),
                      Expanded(
                        child: SingleChildScrollView(
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.onDrag,
                          physics: BouncingScrollPhysics(),
                          scrollDirection: Axis.vertical,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 20, right: 20),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Name', style: TextStyle(fontSize: 16)),
                                SizedBox(height: 8),
                                CommonTextField(
                                  controller: _nameController,
                                  hintText: "Enter your full name",
                                ),
                                SizedBox(height: 16),
                                Text('Phone', style: TextStyle(fontSize: 16)),
                                SizedBox(height: 8),
                                CommonTextField(
                                  controller: _phoneController,
                                  hintText: "Enter your phone",
                                  keyboardType: TextInputType.phone,
                                ),
                                SizedBox(height: 16),
                                Text('Address', style: TextStyle(fontSize: 16)),
                                SizedBox(height: 8),
                                CommonTextField(
                                  controller: _addressController,
                                  hintText: "Enter your address",
                                ),
                                SizedBox(height: 16),
                                CommonDropdownField<Branches>(
                                  label: 'Location',
                                  hintText: 'Choose your location',
                                  value: _selectedLocation,
                                  items: patientController.branches,
                                  itemBuilder: (branch) => Text(
                                    branch.location ?? 'Unnamed',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.black,
                                    ),
                                  ),
                                  onChanged: (value) {
                                    setState(() {
                                      _selectedLocation = value;
                                    });
                                  },
                                ),

                                SizedBox(height: 16),
                                CommonDropdownField<Branches>(
                                  label: 'Branch',
                                  hintText: 'Select the branch',
                                  value: _selectedBranch,
                                  items: patientController.branches,
                                  itemBuilder: (branch) => Text(
                                    branch.name ?? 'Unnamed',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.black,
                                    ),
                                  ),
                                  onChanged: (value) {
                                    setState(() {
                                      _selectedBranch = value;
                                    });
                                  },
                                ),
                                SizedBox(height: 20),
                                Text(
                                  'Treatments',
                                  style: TextStyle(fontSize: 16),
                                ),
                                const SizedBox(height: 12),
                                if (patientController
                                    .selectedTreatments
                                    .isEmpty)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 16,
                                    ),
                                    child: Center(
                                      child: Text(
                                        'No treatments added yet',
                                        style: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 15,
                                        ),
                                      ),
                                    ),
                                  )
                                else
                                  ...patientController.selectedTreatments.asMap().entries.map((
                                    e,
                                  ) {
                                    final idx = e.key;
                                    final t = e.value;
                                    return Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 12,
                                      ),
                                      child: Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: Colors.grey[50],
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          border: Border.all(
                                            color: Colors.grey[300]!,
                                          ),
                                        ),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        flex: 1,
                                                        child: Text(
                                                          "${idx + 1}.",
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 16,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        flex: 6,
                                                        child: Text(
                                                          t.displayName,
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 16,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                        ),
                                                      ),

                                                      const SizedBox(width: 8),
                                                      GestureDetector(
                                                        onTap: () {
                                                          setState(
                                                            () => patientController
                                                                .selectedTreatments
                                                                .removeAt(idx),
                                                          );
                                                        },
                                                        child: CircleAvatar(
                                                          backgroundColor:
                                                              AppColors.redIcon
                                                                  .withOpacity(
                                                                    0.1,
                                                                  ),
                                                          child: Icon(
                                                            Icons.close,
                                                            size: 22,
                                                            color: AppColors
                                                                .redIcon,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 8),
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        flex: 5,
                                                        child: SizedBox(
                                                          width: 12,
                                                        ),
                                                      ),
                                                      Expanded(
                                                        flex: 10,
                                                        child: Text('Male'),
                                                      ),
                                                      Expanded(
                                                        flex: 13,
                                                        child: buildCountBadge(
                                                          t.maleCount,
                                                        ),
                                                      ),
                                                      const SizedBox(width: 12),
                                                      Expanded(
                                                        flex: 12,
                                                        child: Text('Female'),
                                                      ),
                                                      Expanded(
                                                        flex: 13,
                                                        child: buildCountBadge(
                                                          t.femaleCount,
                                                        ),
                                                      ),
                                                      Expanded(
                                                        flex: 9,
                                                        child: SizedBox(
                                                          width: 12,
                                                        ),
                                                      ),
                                                      Expanded(
                                                        flex: 9,
                                                        child: GestureDetector(
                                                          onTap: () =>
                                                              editTreatment(
                                                                idx,
                                                              ),
                                                          child: CircleAvatar(
                                                            backgroundColor:
                                                                AppColors
                                                                    .primaryColor
                                                                    .withOpacity(
                                                                      0.1,
                                                                    ),
                                                            child: Icon(
                                                              Icons.edit,
                                                              size: 20,
                                                              color: AppColors
                                                                  .primaryColor,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                GestureDetector(
                                  onTap: showAddTreatmentSheet,
                                  child: Container(
                                    height: 50,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.primaryColor.withOpacity(
                                        0.3,
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: AppColors.primaryColor
                                            .withOpacity(0.1),
                                        width: 1,
                                      ),
                                    ),
                                    child: Center(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.add,
                                            color: AppColors.textColor,
                                            size: 22,
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            'Add Treatments',
                                            style: TextStyle(
                                              color: AppColors.textColor,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 25),
                                Text(
                                  'Total Amount',
                                  style: TextStyle(fontSize: 16),
                                ),
                                SizedBox(height: 8),
                                CommonTextField(
                                  controller: _totalController,
                                  hintText: "Enter total amount",
                                  keyboardType: TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                                ),
                                SizedBox(height: 16),
                                Text(
                                  'Discount Amount',
                                  style: TextStyle(fontSize: 16),
                                ),
                                SizedBox(height: 8),
                                CommonTextField(
                                  controller: _discountController,
                                  hintText: "Enter discount amount",
                                  keyboardType: TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                                ),
                                SizedBox(height: 16),

                                Text(
                                  'Payment Option',
                                  style: TextStyle(fontSize: 16),
                                ),
                                SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Row(
                                        children: [
                                          Radio<String>(
                                            value: 'Cash',
                                            groupValue: _selectedPayment,
                                            activeColor: AppColors.primaryColor,
                                            onChanged: (value) {
                                              setState(() {
                                                _selectedPayment = value;
                                              });
                                            },
                                          ),
                                          Text(
                                            'Cash',
                                            style: TextStyle(fontSize: 15),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Row(
                                        children: [
                                          Radio<String>(
                                            value: 'Card',
                                            groupValue: _selectedPayment,
                                            activeColor: AppColors.primaryColor,
                                            onChanged: (value) {
                                              setState(() {
                                                _selectedPayment = value;
                                              });
                                            },
                                          ),
                                          Text(
                                            'Card',
                                            style: TextStyle(fontSize: 15),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Row(
                                        children: [
                                          Radio<String>(
                                            value: 'UPI',
                                            groupValue: _selectedPayment,
                                            activeColor: AppColors.primaryColor,
                                            onChanged: (value) {
                                              setState(() {
                                                _selectedPayment = value;
                                              });
                                            },
                                          ),
                                          Text(
                                            'UPI',
                                            style: TextStyle(fontSize: 15),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 16),
                                Text(
                                  'Advance Amount',
                                  style: TextStyle(fontSize: 16),
                                ),
                                SizedBox(height: 8),
                                CommonTextField(
                                  controller: _advanceController,
                                  hintText: "Enter advance amount",
                                  keyboardType: TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                                ),
                                SizedBox(height: 16),
                                Text(
                                  'Balance Amount',
                                  style: TextStyle(fontSize: 16),
                                ),
                                SizedBox(height: 8),
                                CommonTextField(
                                  controller: _balanceController,
                                  hintText: "Enter balance amount",
                                  keyboardType: TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                                ),
                                SizedBox(height: 16),
                                Text(
                                  'Treatment Date',
                                  style: TextStyle(fontSize: 16),
                                ),
                                SizedBox(height: 8),
                                GestureDetector(
                                  onTap: () => _selectTreatmentDate(context),
                                  child: AbsorbPointer(
                                    child: CommonTextField(
                                      controller: _treatmentDateController,
                                      hintText: "Select treatment date",
                                      suffixIcon: const Icon(
                                        Icons.calendar_today_outlined,
                                        color: AppColors.primaryColor,
                                        size: 22,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 16),
                                Text(
                                  'Treatment Time',
                                  style: TextStyle(fontSize: 16),
                                ),
                                SizedBox(height: 8),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        color: AppColors.iconColor.withOpacity(
                                          0.08,
                                        ),
                                        child: DropdownButtonFormField<int>(
                                          value: _selectedHour,
                                          hint: const Text('Hour'),
                                          decoration: InputDecoration(
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                  horizontal: 12,
                                                  vertical: 14,
                                                ),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                color: AppColors.primaryColor,
                                                width: 1.5,
                                              ),
                                            ),
                                          ),
                                          items: hours.map((int hour) {
                                            return DropdownMenuItem<int>(
                                              value: hour,
                                              child: Text(
                                                hour.toString().padLeft(2, '0'),
                                              ),
                                            );
                                          }).toList(),
                                          onChanged: (int? newValue) {
                                            setState(() {
                                              _selectedHour = newValue;
                                            });
                                          },
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Container(
                                        color: AppColors.iconColor.withOpacity(
                                          0.08,
                                        ),
                                        child: DropdownButtonFormField<int>(
                                          value: _selectedMinute,
                                          hint: const Text('Minutes'),
                                          decoration: InputDecoration(
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                  horizontal: 12,
                                                  vertical: 14,
                                                ),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                color: AppColors.primaryColor,
                                                width: 1.5,
                                              ),
                                            ),
                                          ),
                                          items: minutes.map((int minute) {
                                            return DropdownMenuItem<int>(
                                              value: minute,
                                              child: Text(
                                                minute.toString().padLeft(
                                                  2,
                                                  '0',
                                                ),
                                              ),
                                            );
                                          }).toList(),
                                          onChanged: (int? newValue) {
                                            setState(() {
                                              _selectedMinute = newValue;
                                            });
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 30),
                                CustomButton(
                                  isLoading: patientController.isLoading,
                                  title: 'Save',
                                  onPressed: () async {
                                    if (_nameController.text.isEmpty ||
                                        _phoneController.text.isEmpty ||
                                        _selectedBranch == null ||
                                        patientController
                                            .selectedTreatments
                                            .isEmpty ||
                                        _selectedPayment == null) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            "Please fill all required fields",
                                          ),
                                        ),
                                      );
                                      return;
                                    }
                                    DateTime? finalDateTime;
                                    if (_selectedTreatmentDate != null &&
                                        _selectedHour != null &&
                                        _selectedMinute != null) {
                                      finalDateTime = DateTime(
                                        _selectedTreatmentDate!.year,
                                        _selectedTreatmentDate!.month,
                                        _selectedTreatmentDate!.day,
                                        _selectedHour!,
                                        _selectedMinute!,
                                      );
                                    }
                                    final success = await patientController
                                        .addNewPatient(
                                          name: _nameController.text.trim(),
                                          phone: _phoneController.text.trim(),
                                          address: _addressController.text
                                              .trim(),
                                          payment: _selectedPayment!,
                                          totalAmount:
                                              double.tryParse(
                                                _totalController.text.trim(),
                                              ) ??
                                              0.0,
                                          discountAmount:
                                              double.tryParse(
                                                _discountController.text.trim(),
                                              ) ??
                                              0.0,
                                          advanceAmount:
                                              double.tryParse(
                                                _advanceController.text.trim(),
                                              ) ??
                                              0.0,
                                          balanceAmount:
                                              double.tryParse(
                                                _balanceController.text.trim(),
                                              ) ??
                                              0.0,
                                          treatmentDateTime: finalDateTime,
                                          branchId: _selectedBranch?.id,
                                          executive:
                                              patientController.username ??
                                              'User',
                                          treatments: patientController
                                              .selectedTreatments,
                                        );
                                    if (success) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            "Patient registered successfully!",
                                          ),
                                        ),
                                      );
                                      final pdfBytes = await pdfService
                                          .generatePdf(
                                            patientController
                                                .filteredPatients
                                                .first,
                                          );
                                      Navigator.pop(context);

                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              PdfViewScreen(pdfBytes: pdfBytes),
                                        ),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            "Failed: ${patientController.error ?? 'Unknown error'}",
                                          ),
                                        ),
                                      );
                                    }
                                  },
                                ),
                                SizedBox(height: 50),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
          );
        },
      ),
    );
  }

  Future<void> _selectTreatmentDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedTreatmentDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primaryColor,
              onPrimary: Colors.white,
              onSurface: Colors.black87,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primaryColor,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _selectedTreatmentDate) {
      setState(() {
        _selectedTreatmentDate = picked;
        _treatmentDateController.text = DateFormat(
          'dd MMM yyyy',
        ).format(picked);
      });
    }
  }

  Widget buildCountBadge(int count) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.primaryColor.withOpacity(0.4)),
      ),
      child: Center(
        child: Text(
          '$count',
          style: TextStyle(
            color: AppColors.primaryColor,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  void showAddTreatmentSheet() {
    final patientController = Provider.of<PatientListController>(
      context,
      listen: false,
    );
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => AddTreatmentBottomSheet(
        onSave: (treatment, male, female) {
          setState(() {
            patientController.selectedTreatments.add(
              TreatmentEntry(
                treatment: treatment,
                maleCount: male,
                femaleCount: female,
              ),
            );
          });
        },
      ),
    );
  }

  void editTreatment(int index) {
    final patientController = Provider.of<PatientListController>(
      context,
      listen: false,
    );
    final t = patientController.selectedTreatments[index];
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => AddTreatmentBottomSheet(
        treatment: t.treatment,
        male: t.maleCount,
        female: t.femaleCount,
        onSave: (treatment, male, female) {
          setState(() {
            patientController.selectedTreatments[index] = TreatmentEntry(
              treatment: treatment,
              maleCount: male,
              femaleCount: female,
            );
          });
        },
      ),
    );
  }
}
