import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../api_config.dart';
import '../binding/dashboard.dart';

class DashboardController extends GetxController {
  final tempStorage = GetStorage();
  final token = ''.obs;
  final username = ''.obs;
  final email = ''.obs;
  final isLoading = false.obs;

  final totalUser = 0.obs;
  final totalRuangan = 0.obs;
  final totalBooking = 0.obs;
  final tersedia = 0.obs;

  @override
  void onInit() {
    super.onInit();
    // Ambil data yang disimpan saat login
    token.value = tempStorage.read('token') ?? '';
    username.value = tempStorage.read('username') ?? '';
    email.value = tempStorage.read('email') ?? '';
    fetchDashboard();
  }

  Future<void> fetchDashboard() async {
    isLoading.value = true;
    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.baseUrl}/dashboard'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer ${token.value}',
        },
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        final data = DashboardModel.fromJson(body['data']);

        totalUser.value = data.totalUser;
        totalRuangan.value = data.totalRuangan;
        totalBooking.value = data.totalBooking;
        tersedia.value = data.ruanganTersedia;
      } else {
        Get.snackbar('Error', 'Gagal memuat dashboard (${response.statusCode})');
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