import 'package:get/get.dart';
import 'package:networsys_task/core/utils/app_string.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageServices extends GetxService {
  late SharedPreferences _prefs;

  Future<StorageServices> init() async {
    _prefs = await SharedPreferences.getInstance();
    return this;
  }

  Future<bool> saveToken(String token) async =>
      await _prefs.setString(AppString.token, token);

  String? getToken() => _prefs.getString(AppString.token);

  Future<bool> clearToken() async => await _prefs.remove(AppString.token);
}
