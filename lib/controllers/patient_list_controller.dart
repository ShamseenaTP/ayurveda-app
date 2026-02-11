import 'dart:convert';
import 'package:ayurvedha/core/constants/api_constant.dart';
import 'package:ayurvedha/data/models/branch_list_model.dart';
import 'package:ayurvedha/data/models/patient_list_model.dart';
import 'package:ayurvedha/data/models/treatment_entry_model.dart';
import 'package:ayurvedha/data/models/treatment_list_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:intl/intl.dart';

class PatientListController extends ChangeNotifier {
  List<Patient> allPatients = [];
  List<Patient> displayedPatients = [];
  List<Patient> filteredPatients = [];
  List<Treatment> treatments = [];
  List<Branches> branches = [];
  final List<TreatmentEntry> selectedTreatments = [];

  String sortBy = 'Date';
  String? username;
  String? error;

  bool sortDescending = true;
  bool isLoading = false;
  bool isLoadingAll = false;

  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  // Fetch patient list from API
  Future<PatientListModel?> fetchPatientList() async {
    isLoading = true;
    error = null;
    notifyListeners();
    final token = await secureStorage.read(key: "token");
    if (token == null) {
      error = "No authentication token found";
      isLoading = false;
      notifyListeners();
    }
    final url = Uri.parse('${Config.baseUrl}PatientList');
    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final patientData = PatientListModel.fromJson(jsonData);
        allPatients = patientData.patient ?? [];
        filteredPatients = allPatients;
        isLoading = false;
        notifyListeners();
      } else {
        error = 'Failed: ${response.statusCode}';
      }
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
    return null;
  }

  // fetch treatment list
  Future<TreatmentListModel?> fetchTreatmentList() async {
    error = null;
    notifyListeners();
    final token = await secureStorage.read(key: "token");
    if (token == null) {
      error = "No authentication token found";
      notifyListeners();
    }
    final url = Uri.parse('${Config.baseUrl}TreatmentList');
    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final treatmentData = TreatmentListModel.fromJson(jsonData);
        treatments = treatmentData.treatments ?? [];
        notifyListeners();
      } else {
        error = 'Failed: ${response.statusCode}';
      }
    } catch (e) {
      error = e.toString();
    } finally {
      notifyListeners();
    }
    return null;
  }

  // fetch branch list
  Future<BranchListModel?> fetchBranchList() async {
    isLoadingAll = true;
    error = null;
    notifyListeners();
    final token = await secureStorage.read(key: "token");
    if (token == null) {
      error = "No authentication token found";
      isLoadingAll = false;
      notifyListeners();
    }
    final url = Uri.parse('${Config.baseUrl}BranchList');
    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final branchData = BranchListModel.fromJson(jsonData);
        branches = branchData.branches ?? [];
        isLoadingAll = false;
        notifyListeners();
      } else {
        error = 'Failed: ${response.statusCode}';
      }
    } catch (e) {
      error = e.toString();
    } finally {
      isLoadingAll = false;
      notifyListeners();
    }
    return null;
  }

  // search patients
  void searchPatients(String query) {
    if (query.isEmpty) {
      filteredPatients = allPatients;
    } else {
      filteredPatients = allPatients.where((patient) {
        return (patient.name ?? "").toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }

  // Methods for treatments
  void addTreatment(Treatment treatment, int male, int female) {
    selectedTreatments.add(
      TreatmentEntry(
        treatment: treatment,
        maleCount: male,
        femaleCount: female,
      ),
    );
    notifyListeners();
  }

  void updateTreatment(int index, Treatment treatment, int male, int female) {
    if (index < 0 || index >= selectedTreatments.length) return;
    selectedTreatments[index] = TreatmentEntry(
      treatment: treatment,
      maleCount: male,
      femaleCount: female,
    );
    notifyListeners();
  }

  void removeTreatment(int index) {
    if (index < 0 || index >= selectedTreatments.length) return;
    selectedTreatments.removeAt(index);
    notifyListeners();
  }

  void clearAllTreatments() {
    selectedTreatments.clear();
    notifyListeners();
  }

  // In PatientListController.dart
  Future<bool> addNewPatient({
    required String name,
    required String executive,
    required String payment,
    required String phone,
    required String address,
    required double totalAmount,
    required double discountAmount,
    required double advanceAmount,
    required double balanceAmount,
    required DateTime? treatmentDateTime,
    required int? branchId,
    required List<TreatmentEntry> treatments,
  }) async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      final token = await secureStorage.read(key: "token");
      final username = await secureStorage.read(key: "username");
      if (token == null || username == null) {
        error = "Authentication missing";
        isLoading = false;
        notifyListeners();
        return false;
      }
      if (branchId == null) {
        error = "Branch required";
        isLoading = false;
        notifyListeners();
        return false;
      }
      if (treatments.isEmpty) {
        error = "Add at least one treatment";
        isLoading = false;
        notifyListeners();
        return false;
      }
      String formattedDate = "";
      if (treatmentDateTime != null) {
        formattedDate = DateFormat(
          'dd/MM/yyyy-hh:mm a',
        ).format(treatmentDateTime);
      }
      final treatmentIds = treatments
          .map((e) => e.treatment!.id!.toString())
          .join(",");
      final maleCounts = treatments
          .map((e) => e.maleCount.toString())
          .join(",");
      final femaleCounts = treatments
          .map((e) => e.femaleCount.toString())
          .join(",");
      final Map<String, String> passedData = {
        "id": "",
        "name": name.trim(),
        "excecutive": username,
        "payment": payment,
        "phone": phone.trim(),
        "address": address.trim(),
        "total_amount": totalAmount.toInt().toString(),
        "discount_amount": discountAmount.toInt().toString(),
        "advance_amount": advanceAmount.toInt().toString(),
        "balance_amount": balanceAmount.toInt().toString(),
        "date_nd_time": formattedDate,
        "branch": branchId.toString(),
        "treatments": treatmentIds,
        "male": maleCounts,
        "female": femaleCounts,
      };
      final url = Uri.parse("${Config.baseUrl}PatientUpdate");
      final response = await http.post(
        url,
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/x-www-form-urlencoded",
        },
        body: passedData,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        await fetchPatientList();
        clearAllTreatments();
        isLoading = false;
        notifyListeners();
        return true;
      } else {
        error = response.body;
        isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      error = e.toString();
      isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
