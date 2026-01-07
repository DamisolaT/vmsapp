import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vmsmobileapplication/provider/profile/profile_controller.dart';

class CreateEmployeesCard extends StatelessWidget {
  const CreateEmployeesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<ProfileController>(context);

    if (controller.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final employees = controller.createUserEmployeeModel?.data?.content ?? [];

    if (employees.isEmpty) {
      return const Center(child: Text("No employees found"));
    }

    return ListView.builder(
      shrinkWrap: true, // so it works inside another scrollable
      physics: const NeverScrollableScrollPhysics(), // prevent nested scrolling
      itemCount: employees.length,
      itemBuilder: (_, index) {
        final employee = employees[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: ListTile(
            leading: CircleAvatar(
              child: Text(employee.firstName.isNotEmpty ? employee.firstName[0] : "?"),
            ),
            title: Text('${employee.firstName} ${employee.lastName}'),
            subtitle: Text(employee.email),
            trailing: Text(employee.branchName),
          ),
        );
      },
    );
  }
}
