import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/dashboard_controller.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.put(DashboardController());

    Widget statCard(String title, RxInt value) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Obx(
                () => Text(
                  '${value.value}',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(title),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard Page')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Obx(
              () => Text(
                'Hai, ${controller.username.value}',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Obx(() => Text(controller.email.value)),
            const SizedBox(height: 20),
            Expanded(
              child: Obx(
                () => controller.isLoading.value
                    ? const Center(child: CircularProgressIndicator())
                    : GridView.count(
                        crossAxisCount: 2,
                        childAspectRatio: 2.5,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        children: [
                          statCard('Total User', controller.totalUser),
                          statCard('Total Ruangan', controller.totalRuangan),
                          statCard('Total Booking', controller.totalBooking),
                          statCard('Ruangan Tersedia', controller.tersedia),
                        ],
                      ),
              ),
            ),
            ElevatedButton(
              onPressed: controller.logout,
              child: const Text('Logout (Ke Login)'),
            ),
          ],
        ),
      ),
    );
  }
}
