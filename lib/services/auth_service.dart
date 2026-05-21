import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService extends GetxService {
  late SharedPreferences _prefs;
  final RxBool isLoggedIn = false.obs;
  final RxString username = ''.obs;

  Future<AuthService> init() async {
    _prefs = await SharedPreferences.getInstance();
    isLoggedIn.value = _prefs.getBool('isLoggedIn') ?? false;
    username.value = _prefs.getString('username') ?? '';
    return this;
  }

  Future<bool> login(String inputUsername, String password) async {
    if (password == '123230177') {
      await _prefs.setBool('isLoggedIn', true);
      await _prefs.setString('username', inputUsername);
      isLoggedIn.value = true;
      username.value = inputUsername;
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    await _prefs.setBool('isLoggedIn', false);
    await _prefs.remove('username');
    isLoggedIn.value = false;
    username.value = '';
  }
}
