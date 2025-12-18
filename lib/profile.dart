import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  RxBool notificationEnabled = true.obs;
}

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final horizontalPadding = size.width * 0.05;
    final iconSize = size.width * 0.11;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
        child: Column(
          children: [
            SizedBox(height: size.height * 0.03),
            CircleAvatar(
              radius: size.width * 0.12,
              backgroundImage: const AssetImage("assets/images/img.png"),
            ),
            SizedBox(height: size.height * 0.015),
            const Text(
              'Nicolas',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: size.height * 0.007),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.email, size: 16, color: Colors.grey),
                SizedBox(width: 6),
                Text(
                  'nicolas@email.com',
                  style: TextStyle(color: Colors.grey),
                ),
                SizedBox(width: 10),
                Icon(Icons.phone, size: 16, color: Colors.grey),
                SizedBox(width: 4),
                Text(
                  '+1 (555) 123-4567',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
            SizedBox(height: size.height * 0.03),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Settings',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade700,
                ),
              ),
            ),
            SizedBox(height: size.height * 0.015),
            Container(
              padding: EdgeInsets.all(size.width * 0.04),
              decoration: _cardDecoration(),
              child: Row(
                children: [
                  Icon(Icons.notifications_none, size: iconSize),
                  SizedBox(width: size.width * 0.03),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Notifications',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        SizedBox(height: size.height * 0.008),
                        Row(
                          children: [
                            Obx(
                                  () => Switch(
                                value: controller.notificationEnabled.value,
                                onChanged: (val) {
                                  controller.notificationEnabled.value = val;
                                },
                              ),
                            ),
                            SizedBox(width: size.width * 0.02),
                            const Text(
                              'Enable Push Notification',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: size.height * 0.015),

            Container(
              padding: EdgeInsets.all(size.width * 0.04),
              decoration: _cardDecoration(),
              child: Row(
                children: [
                  Icon(Icons.lock_outline, size: iconSize),
                  SizedBox(width: size.width * 0.03),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Change Password',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Update your login password for security',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Colors.grey,
                  ),
                ],
              ),
            ),

            SizedBox(height: size.height * 0.03),

            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.logout, color: Colors.red),
              label: const Text(
                'Sign Out',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.shade200,
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
}
