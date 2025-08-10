import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThankYouScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, size: 100, color: Colors.orange),
              const SizedBox(height: 20),
              const Text("Thank you!", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const Text("Your account has been created."),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Get.offAllNamed('/home'), // <-- FIXED
                style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
                child: const Text("Get Started"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
