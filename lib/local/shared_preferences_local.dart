import 'package:shared_preferences/shared_preferences.dart';
import 'package:test/local/constant.dart';

class SharedPrefs {
  static final SharedPrefs _instance = SharedPrefs._internal();
  factory SharedPrefs() => _instance;

  SharedPrefs._internal();

  SharedPreferences? _prefs;

  /// Init phải gọi trước khi dùng
  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  /// Getter an toàn
  SharedPreferences get prefs {
    if (_prefs == null) {
      throw Exception('SharedPrefs chưa được init');
    }
    return _prefs!;
  }

  // ================== METHODS ==================

  Future<void> setName(String value) async {
    await prefs.setString(Constant.name, value);
  }

  String? getName() {
    return prefs.getString(Constant.name);
  }

  Future<void> setTheme(bool value) async {
    await prefs.setBool(Constant.theme, value);
  }

  bool? getTheme() {
    return prefs.getBool(Constant.theme);
  }


  Future<void> setInt(String key, int value) async {
    await prefs.setInt(key, value);
  }

  int? getInt(String key) {
    return prefs.getInt(key);
  }

  Future<void> remove(String key) async {
    await prefs.remove(key);
  }

  Future<void> clear() async {
    await prefs.clear();
  }
}