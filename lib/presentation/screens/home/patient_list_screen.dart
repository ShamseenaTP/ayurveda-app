import 'package:ayurvedha/controllers/login_controller.dart';
import 'package:ayurvedha/controllers/patient_list_controller.dart';
import 'package:ayurvedha/core/utils/app_colors.dart';
import 'package:ayurvedha/presentation/screens/home/patient/patient_list_card.dart';
import 'package:ayurvedha/presentation/widgets/custom_button.dart';
import 'package:ayurvedha/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class PatientListScreen extends StatefulWidget {
  const PatientListScreen({super.key});

  @override
  State<PatientListScreen> createState() => _PatientListScreenState();
}

class _PatientListScreenState extends State<PatientListScreen> {
  String _sortValue = 'Date';
  final searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final patientListController = Provider.of<PatientListController>(
      context,
      listen: false,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      patientListController.fetchPatientList();
    });
  }

  @override
  void dispose() {
    super.dispose();
    searchController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PatientListController>(
      builder: (context, patientListController, child) => GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            automaticallyImplyLeading: false,
            title: Row(
              children: [
                SizedBox(width: MediaQuery.of(context).size.width * 0.02),
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.teal.shade50,
                  child: Image.asset("assets/logo/logo.png"),
                ),
                SizedBox(width: MediaQuery.of(context).size.width * 0.02),
                Text(
                  'Home',
                  style: TextStyle(
                    fontSize: 20,
                    color: AppColors.textColor.withOpacity(0.8),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            actions: [
              Row(
                children: [
                  Stack(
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
                  SizedBox(width: MediaQuery.of(context).size.width * 0.02),
                  Consumer<LoginController>(
                    builder: (context, loginController, child) => IconButton(
                      icon: Icon(
                        Icons.logout,
                        size: 25,
                        color: AppColors.redIcon,
                      ),
                      onPressed: () {
                        showLogoutDialog(loginController);
                      },
                    ),
                  ),
                  SizedBox(width: MediaQuery.of(context).size.width * 0.06),
                ],
              ),
            ],
          ),
          body: RefreshIndicator(
            color: AppColors.primaryColor,
            onRefresh: () async {
              searchController.clear();
              await patientListController.fetchPatientList();
            },
            child: Stack(
              children: [
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 6,
                            child: SizedBox(
                              height: 40,
                              child: TextField(
                                controller: searchController,
                                onChanged: (value) {
                                  patientListController.searchPatients(value);
                                },
                                decoration: InputDecoration(
                                  hintText: "Search for treatments",
                                  hintStyle: TextStyle(
                                    color: AppColors.iconColor,
                                    fontSize: 13,
                                  ),
                                  prefixIcon: Icon(
                                    Icons.search,
                                    color: AppColors.iconColor,
                                  ),
                                  suffixIcon: searchController.text.isNotEmpty
                                      ? IconButton(
                                          icon: Icon(
                                            Icons.clear,
                                            color: AppColors.iconColor,
                                          ),
                                          onPressed: () {
                                            searchController.clear();
                                            patientListController
                                                .searchPatients('');
                                          },
                                        )
                                      : null,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                      color: Colors.grey.shade400,
                                    ),
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(
                                    vertical: 4,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Sort by:"),
                          DropdownButton<String>(
                            value: _sortValue,
                            underline: const SizedBox(),
                            items: const [
                              DropdownMenuItem(
                                value: "Date",
                                child: Text("Date"),
                              ),
                              DropdownMenuItem(
                                value: "Name",
                                child: Text("Name"),
                              ),
                              DropdownMenuItem(
                                value: "Price",
                                child: Text("Price"),
                              ),
                            ],
                            onChanged: (value) {
                              if (value != null) {
                                setState(() => _sortValue = value);
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1),
                    patientListController.isLoading
                        ? Expanded(
                            child: Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primaryColor,
                              ),
                            ),
                          )
                        : patientListController.allPatients.isEmpty
                        ? Center(
                            child: Text(
                              "No patients available",
                              style: TextStyle(
                                color: AppColors.textColor,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        : Expanded(
                            child: ListView.builder(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              itemCount:
                                  patientListController.filteredPatients.length,
                              itemBuilder: (context, index) {
                                final patient = patientListController
                                    .filteredPatients[index];
                                return BookingCard(
                                  rank: index + 1,
                                  name: patient.name ?? "Unknown",
                                  address: patient.address ?? "No Address",
                                  date: DateFormat(
                                    'dd-MM-yyyy',
                                  ).format(patient.createdAt ?? DateTime.now()),
                                  user: patient.user ?? "No Therapist",
                                );
                              },
                            ),
                          ),

                    Padding(
                      padding: const EdgeInsets.only(
                        left: 10,
                        right: 10,
                        bottom: 20,
                      ),
                      child: CustomButton(
                        title: 'Register Now',
                        onPressed: () {
                          Navigator.pushNamed(context, AppRoutes.addPatient);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showLogoutDialog(LoginController controller) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.textColor.withOpacity(0.8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          title: Text(
            'Confirm Logout',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.buttonTextColor.withOpacity(0.5),
            ),
          ),
          content: Text(
            'Do you really want to logout?',
            style: TextStyle(
              fontSize: 16,
              color: AppColors.buttonTextColor.withOpacity(0.5),
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: AppColors.buttonTextColor.withOpacity(0.5),
                  fontSize: 16,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  controller.logout(context);
                });
              },
              child: Text(
                'Logout',
                style: TextStyle(
                  color: AppColors.redIcon.withOpacity(0.5),
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
