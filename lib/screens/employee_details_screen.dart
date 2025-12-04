import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/employee_model.dart';

class EmployeeDetailsScreen extends StatefulWidget {
  const EmployeeDetailsScreen({super.key});

  @override
  State<EmployeeDetailsScreen> createState() => _EmployeeDetailsScreenState();
}

class _EmployeeDetailsScreenState extends State<EmployeeDetailsScreen> {
  final _formKey = GlobalKey<FormState>();

  final _fullNameController = TextEditingController();

  // gender state
  String? _selectedGender;

  // dropdown state
  String? _selectedDepartment;

  final List<String> _departments = ["Sales", "IT", "Support"];

  // list to store multiple employees
  final List<EmployeeModel> _employees = [];

  final uuid = const Uuid();

  @override
  void dispose() {
    _fullNameController.dispose();
    super.dispose();
  }

  void _addEmployee() {
    if (_formKey.currentState!.validate()) {
      final newEmployee = EmployeeModel(
        id: uuid.v4(), // auto generated employee id
        fullName: _fullNameController.text.trim(),
        gender: _selectedGender!,
        department: _selectedDepartment!,
      );

      setState(() {
        _employees.add(newEmployee);

        // clear form
        _fullNameController.clear();
        _selectedGender = null;
        _selectedDepartment = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Employee Details"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Full Name
              TextFormField(
                controller: _fullNameController,
                decoration: InputDecoration(
                  labelText: "Employee Full Name",
                  hintText: "Enter full name",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter full name";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Gender Radio Buttons
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Gender",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              RadioListTile(
                title: const Text("Male"),
                value: "Male",
                groupValue: _selectedGender,
                onChanged: (value) {
                  setState(() => _selectedGender = value);
                },
              ),
              RadioListTile(
                title: const Text("Female"),
                value: "Female",
                groupValue: _selectedGender,
                onChanged: (value) {
                  setState(() => _selectedGender = value);
                },
              ),
              RadioListTile(
                title: const Text("Other"),
                value: "Other",
                groupValue: _selectedGender,
                onChanged: (value) {
                  setState(() => _selectedGender = value);
                },
              ),

              if (_selectedGender == null)
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Please select gender",
                    style: TextStyle(color: Colors.red),
                  ),
                ),

              const SizedBox(height: 10),

              // Department Dropdown
              DropdownButtonFormField<String>(
                value: _selectedDepartment,
                items: _departments.map((dept) {
                  return DropdownMenuItem(
                    value: dept,
                    child: Text(dept),
                  );
                }).toList(),
                decoration: InputDecoration(
                  labelText: "Department",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.business),
                ),
                onChanged: (value) {
                  setState(() => _selectedDepartment = value);
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please select department";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Add Employee Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    if (_selectedGender == null) return;
                    _addEmployee();
                  },
                  icon: const Icon(Icons.add),
                  label: const Text("Add Employee"),
                ),
              ),

              const SizedBox(height: 20),

              // Showing employee list
              Expanded(
                child: _employees.isEmpty
                    ? const Center(child: Text("No employees added yet"))
                    : ListView.builder(
                        itemCount: _employees.length,
                        itemBuilder: (context, index) {
                          final emp = _employees[index];
                          return Card(
                            child: ListTile(
                              leading: CircleAvatar(
                                child: Text(emp.fullName[0]),
                              ),
                              title: Text(emp.fullName),
                              subtitle:
                                  Text("${emp.gender} • ${emp.department}"),
                              trailing: Text(emp.id.substring(0, 6)),
                            ),
                          );
                        },
                      ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
