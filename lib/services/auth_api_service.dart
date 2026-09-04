import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../core/constants/api_constants.dart'; 

class SignupResponse {
  final bool isSuccess;
  final bool isInvalidOtp;
  final bool attemptsExceeded;
  final String message;

  const SignupResponse._({
    required this.isSuccess,
    required this.isInvalidOtp,
    required this.attemptsExceeded,
    required this.message,
  });

  const SignupResponse.success()
    : this._(
        isSuccess: true,
        isInvalidOtp: false,
        attemptsExceeded: false,
        message: 'success',
      );

  const SignupResponse.failure(String message)
    : this._(
        isSuccess: false,
        isInvalidOtp: false,
        attemptsExceeded: false,
        message: message,
      );

  const SignupResponse.invalidOtp({required String message}) 
    : this._(
         isSuccess: false,
         isInvalidOtp: true,
         attemptsExceeded: false,
         message: message,
       );

  const SignupResponse.attemptsExceeded({required String message})
    : this._(
        isSuccess: false,
        isInvalidOtp: false,
        attemptsExceeded: true,
        message: message,
      );
}

class AuthApiService {
  static final String _baseUrl = ApiConstants.authUrl;
  static const _secureStorage = FlutterSecureStorage();
  static const Duration _timeoutDuration = Duration(seconds: 10);

  static Future<SignupResponse> signupUser(Map<String, dynamic> userData, String otp) async {
    try {
      // Instead of sending the OTP in the URL, put it inside the Body according to the Spring Boot DTO
      final requestData = Map<String, dynamic>.from(userData);
      requestData['otp'] = otp;

      final response = await http.post(
        Uri.parse('$_baseUrl/signup'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(requestData),
      ).timeout(_timeoutDuration);

      // Getting the JSON Response from Spring Boot ({"message": "..."} or {"error": "..."})
      Map<String, dynamic> responseData = {};
      try {
        responseData = jsonDecode(response.body);
      } catch (_) {
        responseData = {'error': response.body};
      }

      final String message = responseData['message']?.toString() ?? responseData['error']?.toString() ?? 'Registration failed.';

      // Handling different response scenarios based on status code and message
      if (response.statusCode == 200 || response.statusCode == 201) {
        // සාර්ථකයි
        return const SignupResponse.success();
      } else if (response.statusCode == 400 && message.toLowerCase().contains('otp')) {
        // Invalid OTP
        return SignupResponse.invalidOtp(message: message);
      } else {
        // Attempts exceeded or other errors
        return SignupResponse.failure(message);
      }

    } on TimeoutException {
      return const SignupResponse.failure('Request timed out. Please try again.');
    } on SocketException {
      return const SignupResponse.failure('Network Error! Please try again.');
    } catch (_) {
      return const SignupResponse.failure('An unexpected error occurred.');
    }
  }

  // Send OTP API Call
  static Future<String> sendOtp(String email, String nic) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/send-otp'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "nic": nic}),
      ).timeout(_timeoutDuration);

      if (response.statusCode == 200) {
        return "success";
      } else {
        try {
          final responseData = jsonDecode(response.body);
          return responseData['error'] ?? "Failed to send OTP. Please try again.";
        } catch (e) {
          return "An unexpected error occurred.";
        }
      }
    } on TimeoutException {
      return "Request timed out. Please try again.";
    } on SocketException {
      return "Network Error: Could not connect to the server.";
    } catch (e) {
      return "An unexpected error occurred.";
    }
  }

  // Login API Call
  static Future<String> loginUser(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/login'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      ).timeout(_timeoutDuration);

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        final String token = responseData['token'];

        await _secureStorage.write(key: 'jwt_token', value: token);
        return "success";
      } else {
        try {
          final responseData = jsonDecode(response.body);
          return responseData['error'] ?? "Login failed.";
        } catch (e) {
          return response.body;
        }
      }
    } on TimeoutException {
      return "Request timed out. Please check your connection.";
    } catch (e) {
      return "Network Error! Please try again.";
    }
  }

  // Forgot Password - Send OTP
  static Future<String> sendForgotPasswordOtp(String email, String nic) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/forgot-password/send-otp'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "nic": nic}),
      ).timeout(_timeoutDuration);

      if (response.statusCode == 200) return "success";

      try {
        final responseData = jsonDecode(response.body);
        return responseData['error'] ?? "Failed to send OTP.";
      } catch (e) {
        return response.body;
      }
    } on TimeoutException {
      return "Request timed out.";
    } catch (e) {
      return "Network Error! Please try again.";
    }
  }

  // Forgot Password - Reset Password
  static Future<String> resetPassword(String email, String otp, String newPassword) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/forgot-password/reset'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "otp": otp, "newPassword": newPassword}),
      ).timeout(_timeoutDuration);

      if (response.statusCode == 200) return "success";

      try {
        final responseData = jsonDecode(response.body);
        return responseData['error'] ?? "Failed to reset password.";
      } catch (e) {
        return response.body;
      }
    } on TimeoutException {
      return "Request timed out.";
    } catch (e) {
      return "Network Error! Please try again.";
    }
  }

  // Company Request
  static Future<String> submitCompanyRequest(Map<String, dynamic> requestData) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/company-request'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(requestData),
      ).timeout(_timeoutDuration);

      if (response.statusCode == 200) {
        return "success";
      } else {
        final responseBody = jsonDecode(response.body);
        return responseBody['error'] ?? "Failed to submit request.";
      }
    } on TimeoutException {
      return "Request timed out. Server took too long to respond.";
    } catch (e) {
      return "Network Error: Could not connect to the server.";
    }
  }

  static Future<void> logout() async {
    await _secureStorage.delete(key: 'jwt_token');
  }
}