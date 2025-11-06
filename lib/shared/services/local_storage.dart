import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class CacheHelper {
  static  FlutterSecureStorage _storage =FlutterSecureStorage();

  static AndroidOptions _getAndroidOptions() => const AndroidOptions(
    encryptedSharedPreferences: true,
  );

  static IOSOptions _getIOSOptions() =>
      const IOSOptions(accessibility: KeychainAccessibility.first_unlock);

  static WindowsOptions _getWindowsOptions() =>
      const WindowsOptions(useBackwardCompatibility: true);

  /// Initialize storage
  static Future<void> init() async {
    _storage = FlutterSecureStorage(
      aOptions: _getAndroidOptions(),
      iOptions: _getIOSOptions(),
      wOptions: _getWindowsOptions(),
    );
  }

  static Future<void> saveData(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  static Future<String?> getData(String key) async {
    try {
      return await _storage.read(key: key);
    } catch (e) {
      print("CacheHelper::getData error → $e");
      return null;
    }
  }

  static Future<void> removeData(String key) async {
    await _storage.delete(key: key);
  }

  static Future<void> clearData() async {
    await _storage.deleteAll();
  }
}
