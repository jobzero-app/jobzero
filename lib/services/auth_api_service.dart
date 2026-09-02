import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthApiService {
  static const String _baseUrl = 'http://10.0.2.2:8080/api/v1/auth';

  // API Call for sending OTP
  static Future<http.Response> sendOtp(String email) async {
    return await http.post(Uri.parse('$_baseUrl/send-otp?email=$email'));
  }

  // API Call to Save User with OTP
  static Future<http.Response> signupUser(Map<String, dynamic> userData, String otp) async {
    return await http.post(
      Uri.parse('$_baseUrl/signup?otp=$otp'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(userData),
    );
  }

  // Saving the Login API Call and Token (Newly Added Section)
  static Future<String> loginUser(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/login'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );

      if (response.statusCode == 200) {
        // If the Token is successfully received, it is saved via SharedPreferences
        final responseData = jsonDecode(response.body);
        final String token = responseData['token'];

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('jwt_token', token);
        
        return "success";
      } else {
        // The message that appears if the password is incorrect
        return response.body; 
      }
    } catch (e) {
      return "Network Error! Please try again.";
    }
  }

  // Forgot Password: Request an OTP by sending email and NIC
  static Future<String> sendForgotPasswordOtp(String email, String nic) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/forgot-password/send-otp'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "nic": nic}),
      );
      if (response.statusCode == 200) return "success";
      return response.body; 
    } catch (e) {
      return "Network Error! Please try again.";
    }
  }

  // Forgot Password: Reset by sending OTP and new password
  static Future<String> resetPassword(String email, String otp, String newPassword) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/forgot-password/reset'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "otp": otp, "newPassword": newPassword}),
      );
      if (response.statusCode == 200) return "success";
      return response.body;
    } catch (e) {
      return "Network Error! Please try again.";
    }
  }

}