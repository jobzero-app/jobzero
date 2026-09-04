import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  // Base URL for API requests
  static String get baseUrl => dotenv.env['API_BASE_URL'] ?? (throw Exception('API_BASE_URL not found in .env file'));
  
  // Authentication endpoint
  static String get authUrl => '$baseUrl/auth';
}