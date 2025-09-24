import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../viewmodels/mcq_viewmodel.dart';
import 'splash_screen.dart';

class LoginPage extends StatelessWidget {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final McqViewModel controller = Get.find();

  void login(BuildContext context) {
    final name = nameController.text.trim();
    final phone = phoneController.text.trim();

    if (name.isEmpty || phone.isEmpty) {
      Get.snackbar("Error", "Name & Phone required");
      return;
    }

    controller.userId = 1;
    controller.primaryPhone.value = phone;
    Get.off(() => SplashScreen());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          width: 400,
          decoration: BoxDecoration(
            color: Colors.grey.shade900,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Login", style: TextStyle(fontSize: 28, color: Colors.white)),
              const SizedBox(height: 20),
              TextField(
                controller: nameController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Name",
                  hintStyle: const TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: Colors.grey.shade800,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: phoneController,
                style: const TextStyle(color: Colors.white),
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: "Phone",
                  hintStyle: const TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: Colors.grey.shade800,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => login(context),
                child: const Text("Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
