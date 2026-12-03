import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../api_config.dart';

class LoginController extends GetxController {
  final tempStorage = GetStorage();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  void login() async {
    try {
      final response = await http.post(
        Uri.parse('${ApiConfig.baseUrl}/login'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'email': emailController.text,
          'password': passwordController.text,
        }),
      );

      final responseBody = jsonDecode(response.body);

      if (response.statusCode == 200) {
        // Simpan data ke penyimpanan lokal
        tempStorage.write('token', responseBody['token']);
        tempStorage.write('username', responseBody['user']['name']);
        tempStorage.write('email', responseBody['user']['email']);

        Get.snackbar(
          "Sukses",
          "Selamat Datang!",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        Get.offAllNamed('/dashboard');
      } else {
        Get.snackbar(
          "Error",
          "Gagal login! ${responseBody['message']}",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print(e);
      Get.snackbar(
        "Error",
        "Tidak dapat terhubung ke server",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}