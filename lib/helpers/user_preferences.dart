import 'package:shared_preferences/shared_preferences.dart';

class UserPreferences {
  static late SharedPreferences _preferences;

  static const _keyToken = 'token';
  static const _keyUserId = 'userId';
  static const _keyCartId = 'cartId';

  static Future init() async =>
      _preferences = await SharedPreferences.getInstance();

  static Future setToken(String token) async =>
      _preferences.setString(_keyToken, token);

  static String? getToken() => _preferences.getString(_keyToken);

  static Future setUserId(String userId) async =>
      _preferences.setString(_keyUserId, userId);

  static String? getUserId() => _preferences.getString(_keyUserId);

  static Future setCartId(String cartId) async =>
      _preferences.setString(_keyCartId, cartId);

  static String? getCartId() => _preferences.getString(_keyCartId);

  static Future clearCartId() async => _preferences.remove(_keyCartId);

  static Future clearAll() async => _preferences.clear();
}
