import 'package:shared_preferences/shared_preferences.dart';

/// Helper class for local storage operations using SharedPreferences
class CacheHelper {
  static late SharedPreferences sharedPreferences;

  /// Initialize SharedPreferences instance
  static Future<void> init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  /// Save a boolean value to local storage
  /// 
  /// [key] - Storage key
  /// [value] - Boolean value to store
  static Future<bool> putBoolean({
    required String key,
    required bool value,
  }) async {
    return await sharedPreferences.setBool(key, value);
  }

  /// Get a boolean value from local storage
  /// 
  /// [key] - Storage key
  /// Returns the boolean value or null if not found
  static bool? getBoolean({
    required String key,
  }) {
    return sharedPreferences.getBool(key);
  }
  
  /// Save a string value to local storage
  /// 
  /// [key] - Storage key
  /// [value] - String value to store
  static Future<bool> putString({
    required String key,
    required String value,
  }) async {
    return await sharedPreferences.setString(key, value);
  }
  
  /// Get a string value from local storage
  /// 
  /// [key] - Storage key
  /// Returns the string value or null if not found
  static String? getString({
    required String key,
  }) {
    return sharedPreferences.getString(key);
  }
  
  /// Remove a value from local storage
  /// 
  /// [key] - Storage key to remove
  static Future<bool> removeData({
    required String key,
  }) async {
    return await sharedPreferences.remove(key);
  }
}
