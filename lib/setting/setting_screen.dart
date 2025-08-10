import 'package:flutter/material.dart';
import 'package:task8/custom_drawer.dart';
import 'package:task8/setting/change_password.dart';
import 'package:task8/setting/edit_profile.dart';
import 'package:task8/setting/notification.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  bool isDarkTheme = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
         drawer: const CustomDrawer(),
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [

          /// 🧑‍💼 Edit Profile
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Edit Profile'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const EditProfileScreen()),
              );
            },
          ),

          /// 🔐 Change Password
          ListTile(
            leading: const Icon(Icons.lock),
            title: const Text('Change Password'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ChangePasswordScreen()),
              );
            },
          ),

          /// 🔔 Open Notification Screen
          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text('Notification'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationScreen()),
              );
            },
          ),

          /// ℹ️ About App
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About App'),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: "FurniView – AR Furniture App",
                applicationVersion: "1.0.0+1",
                applicationIcon: const Icon(Icons.chair, size: 40, color: Colors.deepPurple),
                children: const [
                  SizedBox(height: 10),
                  Text(
                    "FurniView is a smart furniture shopping app that helps users visualize furniture in their real home using Augmented Reality (AR).",
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Key Features:",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text("• Try furniture virtually using AR visualization."),
                  Text("• Browse multiple furniture categories and types."),
                  Text("• Easy-to-use interface for cart, checkout, and payment."),
                  Text("• User-friendly settings and profile control."),
                  Text("• Stay updated with notifications and promotions."),
                ],
              );
            },
          ),

          /// 🚪 Logout
          
        ],
      ),
    );
  }
}
