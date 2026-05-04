import 'package:hive/hive.dart';

class AuthService {
  static const String userBox = "users";
  static const String sessionBox = "session";

  Future<bool> signup(String email, String password) async {
    final box = await Hive.openBox(userBox);

    if (box.containsKey(email)) {
      return false;
    }

    await box.put(email, password);
    return true;
  }

  Future<bool> login(String email, String password) async {
    final box = await Hive.openBox(userBox);
    final session = await Hive.openBox(sessionBox);

    if (box.get(email) == password) {
      await session.put("loggedIn", true);
      await session.put("email", email);
      return true;
    }

    return false;
  }

  Future<void> logout() async {
    final session = await Hive.openBox(sessionBox);
    await session.clear();
  }

  Future<bool> isLoggedIn() async {
    final session = await Hive.openBox(sessionBox);
    return session.get("loggedIn", defaultValue: false);
  }
}