import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants/api_constants.dart';

/// Generic API service that handles HTTP requests.
/// Switch between local data and remote API by toggling [useLocalData].
class ApiService {
  final http.Client _client;
  final bool useLocalData;

  ApiService({
    http.Client? client,
    this.useLocalData = true, // Set to false when backend is ready
  }) : _client = client ?? http.Client();

  /// Base headers for all API requests.
  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  /// Add authorization header when user is authenticated.
  Map<String, String> _authHeaders(String token) => {
        ..._headers,
        'Authorization': 'Bearer $token',
      };

  /// Perform a GET request.
  Future<dynamic> get(String endpoint, {String? token}) async {
    final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');
    final response = await _client.get(
      url,
      headers: token != null ? _authHeaders(token) : _headers,
    );
    return _handleResponse(response);
  }

  /// Perform a POST request.
  Future<dynamic> post(String endpoint,
      {Map<String, dynamic>? body, String? token}) async {
    final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');
    final response = await _client.post(
      url,
      headers: token != null ? _authHeaders(token) : _headers,
      body: body != null ? jsonEncode(body) : null,
    );
    return _handleResponse(response);
  }

  /// Perform a PUT request.
  Future<dynamic> put(String endpoint,
      {Map<String, dynamic>? body, String? token}) async {
    final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');
    final response = await _client.put(
      url,
      headers: token != null ? _authHeaders(token) : _headers,
      body: body != null ? jsonEncode(body) : null,
    );
    return _handleResponse(response);
  }

  /// Perform a DELETE request.
  Future<dynamic> delete(String endpoint, {String? token}) async {
    final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');
    final response = await _client.delete(
      url,
      headers: token != null ? _authHeaders(token) : _headers,
    );
    return _handleResponse(response);
  }

  /// Handle API response and errors.
  dynamic _handleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        return jsonDecode(response.body);
      case 401:
        throw ApiException('Non autorisé. Veuillez vous reconnecter.');
      case 403:
        throw ApiException('Accès interdit.');
      case 404:
        throw ApiException('Ressource non trouvée.');
      case 422:
        final errors = jsonDecode(response.body);
        throw ApiException(
            errors['message'] ?? 'Erreur de validation.', errors);
      case 500:
        throw ApiException('Erreur serveur. Réessayez plus tard.');
      default:
        throw ApiException('Erreur inattendue (${response.statusCode}).');
    }
  }

  void dispose() {
    _client.close();
  }
}

/// Custom exception for API errors.
class ApiException implements Exception {
  final String message;
  final dynamic errors;

  ApiException(this.message, [this.errors]);

  @override
  String toString() => 'ApiException: $message';
}
