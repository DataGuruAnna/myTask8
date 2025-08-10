import 'package:flutter/material.dart';
import 'package:task8/custom_drawer.dart';

class FAQScreen extends StatelessWidget {
  const FAQScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final faqList = [
      {
        "question": "What is FurniView?",
        "answer":
            "FurniView is a furniture shopping app that uses AR technology to let you visualize furniture in your space before buying."
      },
      {
        "question": "How does AR visualization work?",
        "answer":
            "You can select a furniture item and use your phone's camera to see how it would look in your real home using Augmented Reality."
      },
      {
        "question": "Can I buy furniture through the app?",
        "answer":
            "Yes, you can add items to your cart and complete the checkout using secure payment options."
      },
      {
        "question": "Is my data safe?",
        "answer":
            "Yes, we use encryption and secure protocols to protect your personal and payment information."
      },
      {
        "question": "How can I contact support?",
        "answer":
            "You can go to the Help section in the app to find contact information like email or phone support."
      },
    ];

    return Scaffold(
         drawer: const CustomDrawer(),
      appBar: AppBar(
        title: const Text("FAQs"),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView.builder(
        itemCount: faqList.length,
        itemBuilder: (context, index) {
          final item = faqList[index];
          return ExpansionTile(
            leading: const Icon(Icons.question_answer),
            title: Text(item["question"]!),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(item["answer"]!),
              )
            ],
          );
        },
      ),
    );
  }
}
