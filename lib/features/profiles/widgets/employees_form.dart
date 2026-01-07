import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/button/button.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/dialogue_box.dart';
import 'package:vmsmobileapplication/provider/profile/profile_controller.dart';

class EmployeesForm extends StatefulWidget {
  const EmployeesForm({super.key});

  @override
  State<EmployeesForm> createState() => _EmployeesFormState();
}

class _EmployeesFormState extends State<EmployeesForm> {
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();

  String? selectedBranch;
  String? selectedGender;

  final List<String> branches = [
    "Admin",
    "Ado Ekiti",
    "Ogbomosho",
    "Osogbo",
    "Ibadan",
  ];

  final List<String> genders = ["Male", "Female"];

  @override
  void dispose() {
    firstName.dispose();
    lastName.dispose();
    email.dispose();
    phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<ProfileController>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Employee"),
        backgroundColor: Colors.red,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("First Name"),
              TextField(
                controller: firstName,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),

              const Text("Last Name"),
              TextField(
                controller: lastName,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),

              const Text("Email"),
              TextField(
                controller: email,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),

              const Text("Phone Number"),
              TextField(
                controller: phone,
                decoration: const InputDecoration(border: OutlineInputBorder()),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16),

              const Text("Gender"),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(border: OutlineInputBorder()),
                value: selectedGender,
                items: genders
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (value) => setState(() {
                  selectedGender = value;
                }),
              ),
              const SizedBox(height: 16),

              const Text("Branch"),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(border: OutlineInputBorder()),
                value: selectedBranch,
                items: branches
                    .map((b) => DropdownMenuItem(value: b, child: Text(b)))
                    .toList(),
                onChanged: (value) => setState(() {
                  selectedBranch = value;
                }),
              ),
              const SizedBox(height: 30),

              AppButton(
                text: "Create",
                textStyle: const TextStyle(color: Colors.white),
                onPressed: () async {
                  if (firstName.text.isEmpty ||
                      lastName.text.isEmpty ||
                      email.text.isEmpty ||
                      phone.text.isEmpty ||
                      selectedGender == null ||
                      selectedBranch == null) {
                    showDialog(
                      context: context,
                      builder: (_) => DialogueBox(
                        title: "Missing Fields",
                        message: "Please fill all fields to continue.",
                        primaryButtonText: "Close",
                        onClose: () => Navigator.pop(context),
                      ),
                    );
                    return;
                  }

                  final success = await controller.createEmployee(
                    firstName: firstName.text.trim(),
                    lastName: lastName.text.trim(),
                    email: email.text.trim(),
                    phone: phone.text.trim(),
                    gender: selectedGender!,
                    branchName: selectedBranch!,
                  );

                  if (!mounted) return;

                  if (success) {
                    showDialog(
                      context: context,
                      builder: (_) => DialogueBox(
                        title: "Success!",
                        message: "Employee added successfully.",
                        primaryButtonText: "Continue",
                        onPrimaryPressed: () {
                          Navigator.pop(context); 
                          Navigator.pop(context); 
                        },
                        onClose: () => Navigator.pop(context),
                      ),
                    );
                  } else {
                    showDialog(
                      context: context,
                      builder: (_) => DialogueBox(
                        title: "Error",
                        message: "Failed to create employee. Try again.",
                        primaryButtonText: "Close",
                        onClose: () => Navigator.pop(context),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
