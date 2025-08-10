import 'package:flutter/material.dart';
import 'package:task8/faq_screen.dart';
import 'package:task8/help_screen.dart';
import 'package:task8/home_screen.dart';
import 'package:task8/gallery_screen.dart';
import 'package:task8/check_out_screen.dart';
import 'package:task8/cart_screen.dart';
import 'package:task8/notification_screen.dart';
import 'package:task8/payment_screen.dart';
import 'package:task8/payment_sucess_screen.dart';
import 'package:task8/profile_screen.dart';
import 'package:task8/reviews_screen.dart';
import 'package:task8/setting/setting_screen.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.deepPurple,
            ),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                'Menu',
                style: TextStyle(color: Color.fromARGB(255, 27, 27, 27), fontSize: 20),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildTile(context, Icons.home, 'Home', HomeScreen()),
                _buildTile(context, Icons.photo_library, 'Gallery', GalleryScreen(category: 'Chairs')),
                _buildTile(context, Icons.shopping_basket, 'Checkout', const CheckoutScreen()),
                _buildTile(context, Icons.shopping_cart, 'Cart', const CartScreen()),
                _buildTile(context, Icons.payment, 'Payment', const PaymentScreen()),
                _buildTile(context, Icons.check_circle, 'Payment Success', const PaymentSuccessScreen()),
                _buildTile(context, Icons.settings, 'Settings', const SettingScreen()),
                _buildTile(context, Icons.question_answer, 'FAQ', const FAQScreen()),
                _buildTile(context, Icons.star, 'Reviews', const ReviewsScreen()),
                _buildTile(context, Icons.notifications, 'Notifications', const NotificationScreen()),
                _buildTile(context, Icons.person, 'Profile', const ProfileScreen()),
                _buildTile(context, Icons.help, 'Help', const HelpScreen()),
              ],
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Logout', style: TextStyle(color: Colors.red)),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Confirm Logout"),
                  content: const Text("Are you sure you want to logout?"),
                  actions: [
                    TextButton(
                      child: const Text("Cancel"),
                      onPressed: () => Navigator.pop(context),
                    ),
                    TextButton(
                      child: const Text("OK"),
                      onPressed: () {
                        Navigator.pop(context); // Close dialog
                        Navigator.pushReplacementNamed(context, '/login');
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  ListTile _buildTile(BuildContext context, IconData icon, String title, Widget screen) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(title),
      onTap: () {
        Navigator.pop(context); // Close the drawer
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => screen),
        );
      },
    );
  }
}
