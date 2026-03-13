import 'package:flutter/material.dart';
import 'package:practice_wlsf/decleared_datatypes.dart';

class FourthScreen extends StatefulWidget {
  const FourthScreen({super.key});

  @override
  State<FourthScreen> createState() => _FourthScreenState();
}

class _FourthScreenState extends State<FourthScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController occupationController = TextEditingController();

  List<UserDetails> users = [];

  void saveDetails() {
    if (_formKey.currentState!.validate()) {
      final user = UserDetails(
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        age: int.parse(ageController.text.trim()),
        occupation: occupationController.text.trim(),
      );

      setState(() {
        users.add(user);
      });

      // Clear fields
      firstNameController.clear();
      lastNameController.clear();
      ageController.clear();
      occupationController.clear();

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('User details saved!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('User Details Form')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // First Name
              TextFormField(
                controller: firstNameController,
                decoration: InputDecoration(
                  labelText: 'First Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter first name' : null,
              ),
              SizedBox(height: 10),

              // Last Name
              TextFormField(
                controller: lastNameController,
                decoration: InputDecoration(
                  labelText: 'Last Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter last name' : null,
              ),
              SizedBox(height: 10),

              // Age
              TextFormField(
                controller: ageController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Age',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value!.isEmpty) return 'Please enter age';
                  final age = int.tryParse(value);
                  if (age == null || age <= 0) return 'Enter a valid age';
                  return null;
                },
              ),
              SizedBox(height: 10),

              // Occupation
              TextFormField(
                controller: occupationController,
                decoration: InputDecoration(
                  labelText: 'Occupation',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter occupation' : null,
              ),
              SizedBox(height: 20),

              // Submit Button
              ElevatedButton(
                onPressed: saveDetails,
                child: Text('Save Details'),
              ),
              SizedBox(height: 20),

              // Display saved users
              users.isEmpty
                  ? Text('No users added yet.')
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: users.length,
                      itemBuilder: (context, index) {
                        final user = users[index];
                        return Card(
                          child: ListTile(
                            leading: CircleAvatar(child: Text("${index + 1}")),
                            title: Text('${user.firstName} ${user.lastName}'),
                            subtitle: Text(
                              'Age: ${user.age}, Occupation: ${user.occupation}',
                            ),
                          ),
                        );
                      },
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
