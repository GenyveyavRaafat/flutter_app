import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CachHelper {
  static late SharedPreferences sharedPreferences;
  static const FlutterSecureStorage secureStorage = FlutterSecureStorage();

  static init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  static Future<bool> saveData({
    required dynamic value,
    required String key,
  }) async {
    bool result;
    if (value is String) {
      result = await sharedPreferences.setString(key, value);
    } else if (value is int) {
      result = await sharedPreferences.setInt(key, value);
    } else if (value is bool) {
      result = await sharedPreferences.setBool(key, value);
    } else if (value is double) {
      result = await sharedPreferences.setDouble(key, value);
    } else {
      throw Exception("Unsupported data type");
    }

    print('Data set: Key = $key, Value = $value');
    return result;
  }

  static dynamic getData({
    required String key,
  }) {
    final value = sharedPreferences.get(key);
    print('Data retrieved: Key = $key, Value = $value');
    return value;
  }

  static Future<bool> removeData({
    required String key,
  }) async {
    final result = await sharedPreferences.remove(key);
    print('Data removed: Key = $key');
    return result;
  }

  static setSecuredString({required String key, required String value}) async {
    const flutterSecureStorage = FlutterSecureStorage();
    debugPrint(
        "FlutterSecureStorage : setSecuredString with key : $key and value : $value");
    await flutterSecureStorage.write(key: key, value: value);
  }

  static getSecuredString({required String key}) async {
    const flutterSecureStorage = FlutterSecureStorage();
    debugPrint('FlutterSecureStorage : getSecuredString with key :');
    return await flutterSecureStorage.read(key: key) ?? '';
  }

  static clearAllSecuredData() async {
    const flutterSecureStorage = FlutterSecureStorage();
    debugPrint('FlutterSecureStorage : all data has been cleared');
    await flutterSecureStorage.deleteAll();
  }

  static Future<void> setSecuredBool({required String key, required bool value}) async {
    await secureStorage.write(key: key, value: value.toString());
  }

  static Future<bool> getSecuredBool({required String key}) async {
    final value = await secureStorage.read(key: key);
    return value == 'true';
  }

}