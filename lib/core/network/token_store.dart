class TokenStore {
  static String? _accessToken;

  static void set(String token) => _accessToken = token;
  static String? get() => _accessToken;
  static void clear() => _accessToken = null;
}