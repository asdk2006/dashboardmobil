import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';

class ApiService {
  // Change this to your API URL
  static const String baseUrl = 'http://localhost/admin_panel/api';
  
  // Storage for auth token
  static String? _authToken;
  
  static void setAuthToken(String token) {
    _authToken = token;
  }
  
  static String? getAuthToken() {
    return _authToken;
  }
  
  static void clearAuthToken() {
    _authToken = null;
  }

  // Get headers with auth token
  static Map<String, String> _getHeaders({bool includeAuth = true}) {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    
    if (includeAuth && _authToken != null) {
      headers['Authorization'] = 'Bearer $_authToken';
    }
    
    return headers;
  }

  // Handle API response
  static Map<String, dynamic> _handleResponse(http.Response response) {
    try {
      final data = json.decode(response.body);
      
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return data;
      } else {
        // Handle error response
        String errorMessage = data['message'] ?? 'An error occurred';
        Map<String, dynamic>? errors = data['errors'];
        
        // Show detailed error message
        if (errors != null && errors.isNotEmpty) {
          String detailedErrors = errors.values.join('\n');
          throw ApiException(errorMessage, detailedErrors, response.statusCode);
        }
        
        throw ApiException(errorMessage, null, response.statusCode);
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Failed to parse response', e.toString(), response.statusCode);
    }
  }

  // GET request
  static Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, String>? queryParams,
    bool includeAuth = true,
  }) async {
    try {
      String url = '$baseUrl$endpoint';
      
      if (queryParams != null && queryParams.isNotEmpty) {
        final query = Uri(queryParameters: queryParams).query;
        url = '$url?$query';
      }
      
      final response = await http.get(
        Uri.parse(url),
        headers: _getHeaders(includeAuth: includeAuth),
      ).timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          throw ApiException('Request timeout', 'The request took too long to complete', 408);
        },
      );
      
      return _handleResponse(response);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error', e.toString(), 0);
    }
  }

  // POST request
  static Future<Map<String, dynamic>> post(
    String endpoint, {
    Map<String, dynamic>? body,
    bool includeAuth = true,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl$endpoint'),
        headers: _getHeaders(includeAuth: includeAuth),
        body: json.encode(body ?? {}),
      ).timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          throw ApiException('Request timeout', 'The request took too long to complete', 408);
        },
      );
      
      return _handleResponse(response);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error', e.toString(), 0);
    }
  }

  // PUT request
  static Future<Map<String, dynamic>> put(
    String endpoint, {
    Map<String, dynamic>? body,
    bool includeAuth = true,
  }) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl$endpoint'),
        headers: _getHeaders(includeAuth: includeAuth),
        body: json.encode(body ?? {}),
      ).timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          throw ApiException('Request timeout', 'The request took too long to complete', 408);
        },
      );
      
      return _handleResponse(response);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error', e.toString(), 0);
    }
  }

  // DELETE request
  static Future<Map<String, dynamic>> delete(
    String endpoint, {
    bool includeAuth = true,
  }) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl$endpoint'),
        headers: _getHeaders(includeAuth: includeAuth),
      ).timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          throw ApiException('Request timeout', 'The request took too long to complete', 408);
        },
      );
      
      return _handleResponse(response);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Network error', e.toString(), 0);
    }
  }

  // Show error snackbar
  static void showError(ApiException error) {
    String message = error.message;
    
    if (error.details != null) {
      message += '\n${error.details}';
    }
    
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.TOP,
      duration: const Duration(seconds: 4),
    );
  }
}

// Custom exception class
class ApiException implements Exception {
  final String message;
  final String? details;
  final int statusCode;
  
  ApiException(this.message, this.details, this.statusCode);
  
  @override
  String toString() {
    if (details != null) {
      return '$message\n$details';
    }
    return message;
  }
}