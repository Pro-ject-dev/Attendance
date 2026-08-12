import 'package:shared_preferences/shared_preferences.dart';
import 'package:swagatham/shared/logger.dart';


class StorageManager {
  const StorageManager._();

  static void init(SharedPreferences sharedPref) {
    _preferences = sharedPref;
    _instance = StorageManager._();
  }

  factory StorageManager() {
    return _instance!;
  }

  static StorageManager? _instance;
  static StorageManager? get instance => _instance;
  static SharedPreferences? _preferences;
  static final String user = 'user';
  static final String role = 'role';

  static final String accToken = 'token';






  static final String  fbToken= 'fbToken';
  Future<bool>  saveStringValue(String key, String value) async {
    _preferences = await SharedPreferences.getInstance();
    final isSaved = await _preferences!.setString(key, value);
    isSaved ? Console.log('Saved $key') : Console.log('Error while saving $key');
    return isSaved;
  }

  Future<bool> saveIntValue(String key, int value) async {
    _preferences = await SharedPreferences.getInstance();
    final isSaved = await _preferences!.setInt(key, value);
    isSaved ? Console.log('Saved $key') : Console.log('Error while saving $key');
    return isSaved;
  }

  Future<bool> saveList(String key, List<String> list) async {
    _preferences = await SharedPreferences.getInstance();
    final isSaved = await _preferences!.setStringList(key, list);
    isSaved ? Console.log('Saved $key') : Console.log('Error while saving $key');
    return isSaved;
  }

  Future<bool> saveBoolValue(String key, bool value) async {
    _preferences = await SharedPreferences.getInstance();
    final isSaved = await _preferences!.setBool(key, value);
    isSaved ? Console.log('Saved $key') : Console.log('Error while saving $key');
    return isSaved;
  }

  bool? getBoolValue(String key) {
    if (_preferences != null) {
      bool? _boolVal = _preferences!.getBool(key);
      if (_boolVal == null)
        return null;
      else
        return _boolVal;
    } else {
      Console.log('empty preferneces var');
    }
    return null;
  }

  String? getStringValue(String key) {
    if (_preferences != null) {
      String? _stringVal = _preferences!.getString(key);
      if (_stringVal == null || _stringVal == '')
        return null;
      else
        return _stringVal;
    } else {
      Console.log('empty preferneces var');
    }
    return null;
  }

  int? getIntValue(String key) {
    if (_preferences != null) {
      int? _stringVal = _preferences!.getInt(key);
      if (_stringVal == null)
        return null;
      else
        return _stringVal;
    } else {
      Console.log('empty preferneces var');
    }
    return null;
  }

  List<String>? getList(String key) {
    if (_preferences != null) {
      List<String>? _listVal = _preferences!.getStringList(key);
      if (_listVal == null || _listVal == [])
        return null;
      else
        return _listVal;
    } else {
      Console.log('empty preferneces var');
    }
    return null;
  }

  Future<bool> clearAllPreferences() async {
    final sharedPreference = await SharedPreferences.getInstance();
    return await sharedPreference.clear();
  }

  Future<bool> clearValueFromPrefs(String key) async {
    if (_preferences != null) {
      return await _preferences!.remove(key);
    }
    return false;
  }
}
