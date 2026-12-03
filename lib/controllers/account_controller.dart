import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../api_config.dart';

class AccountController extends GetxController {
  final tempStorage = GetStorage();
  final isLoading = false.obs;

  final name = ''.obs;
  final email = ''.obs;
  final role = ''.obs;
  final createdAt = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchUser();
  }

  Future<void> fetchUser() async {
    isLoading.value = true;
    try {
      final token = tempStorage.read('token') ?? '';
      final response = await http.get(
        Uri.parse('${ApiConfig.baseUrl}/user'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        name.value = body['name']?.toString() ?? '-';
        email.value = body['email']?.toString() ?? '-';
        role.value = body['role']?.toString() ?? '-';

        // Ambil tanggalnya saja, contoh: 2026-10-22
        final raw = body['created_at']?.toString();
        createdAt.value = raw == null ? '-' : raw.substring(0, 10);
      } else {
        Get.snackbar('Error', 'Gagal memuat profil (${response.statusCode})');
      }
    } catch (e) {
      print(e);
      Get.snackbar('Error', 'Tidak dapat terhubung ke server');
    } finally {
      isLoading.value = false;
    }
  }

  void logout() {
    tempStorage.erase();
    Get.offAllNamed('/login');
  }
}