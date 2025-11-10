import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_hub/controllers/auth_controller.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final name = TextEditingController();
    final email = TextEditingController();
    final password = TextEditingController();
    var role = 'employee'.obs;

    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: name,
                decoration: const InputDecoration(labelText: 'Full Name'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: email,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: password,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
              const SizedBox(height: 10),
            Obx(() => DropdownButtonFormField<String>(
              isExpanded: true,
              initialValue: role.value,
              decoration: const InputDecoration(labelText: 'Select Role'),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
              dropdownColor: Colors.white,
              icon: const Icon(Icons.arrow_drop_down,),
              items: const [
                DropdownMenuItem(
                  value: 'admin',
                  child: Row(
                    children: [
                      Icon(Icons.admin_panel_settings, color: Colors.blue),
                      SizedBox(width: 10),
                      Text(
                        'Admin',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
                DropdownMenuItem(
                  value: 'employee',
                  child: Row(
                    children: [
                      Icon(Icons.person, color: Colors.green),
                      SizedBox(width: 10),
                      Text(
                        'Employee',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ],
              onChanged: (v) => role.value = v!,
            )),


            const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => auth.register(
                    name.text.trim(),
                    email.text.trim(),
                    password.text.trim(),
                    role.value),
                child: const Text('Register'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
