/// Centralized API configuration.
/// Update [baseUrl] when your backend is ready.
class ApiConstants {
  ApiConstants._();

  // ── Base configuration ─────────────────────────────────────
  /// Change this to your production or staging URL.
  static const String baseUrl = 'https://api.etudiantsn.com/api/v1';

  /// Request timeout in seconds.
  static const int timeoutSeconds = 30;

  // ── Endpoints ──────────────────────────────────────────────
  static const String activities = '/activities';
  static const String schools = '/schools';
  static const String housing = '/housing';
  static const String library = '/library';
  static const String readingClubs = '/reading-clubs';
  static const String emergencies = '/emergencies';
  static const String associations = '/associations';
  static const String guides = '/guides';
  static const String services = '/services';
  static const String security = '/security-tips';
  static const String auth = '/auth';
  static const String users = '/users';
}
