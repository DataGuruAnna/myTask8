import 'package:flutter/material.dart';
import 'package:task8/check_out_screen.dart';
import 'package:task8/payment_sucess_screen.dart';
import 'package:task8/setting/setting_screen.dart';
import 'home_screen.dart';
import 'gallery_screen.dart';

import 'cart_screen.dart';
import 'payment_screen.dart';

import 'faq_screen.dart';
import 'reviews_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';
import 'help_screen.dart';

class AppScaffold extends StatelessWidget {
  final String title;
  final Widget body;

  const AppScaffold({super.key, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.deepPurple,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.deepPurple),
              child: Text("Menu", style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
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
      body: body,
    );
  }

  ListTile _buildTile(BuildContext context, IconData icon, String title, Widget screen) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context); // close the drawer
        Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
      },
    );
  }
}
