import 'package:flutter/material.dart';
import '../../widgets/fragments/notification_order.dart';

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: ListView(
            children: [
              NotificationOrder(statusNotification: false),
              NotificationOrder(statusNotification: true),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        elevation: 0,
        height: 80,
        selectedIndex: 1,

        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: "Beranda",
          ),
          NavigationDestination(
            icon: Icon(Icons.local_activity_outlined),
            label: "Aktivitas",
          ),
          NavigationDestination(icon: Icon(Icons.chat_outlined), label: "Chat"),
          NavigationDestination(
            icon: Icon(Icons.people_outline_rounded),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
