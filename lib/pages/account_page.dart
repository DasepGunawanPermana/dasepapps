import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/account_controller.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AccountController controller = Get.put(AccountController());

    Widget infoTile(IconData icon, String label, RxString value) {
      return ListTile(
        leading: Icon(icon),
        title: Text(label),
        subtitle: Obx(() => Text(value.value)),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: Obx(
        () => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const SizedBox(height: 12),
                  const Center(
                    child: CircleAvatar(
                      radius: 48,
                      child: Icon(Icons.person, size: 48),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Center(
                    child: Text(
                      controller.name.value,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  infoTile(Icons.email, 'Email', controller.email),
                  const Divider(),
                  infoTile(Icons.badge, 'Role', controller.role),
                  const Divider(),
                  infoTile(Icons.calendar_today, 'Bergabung',
                      controller.createdAt),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: controller.logout,
                    child: const Text('Logout'),
                  ),
                ],
              ),
      ),
    );
  }
}