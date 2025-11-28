import 'package:shared_preferences/shared_preferences.dart';

class Session {
  /// Guarda los datos del usuario en SharedPreferences
  static Future<void> saveUser({
    required int id,
    required String name,
    required String email,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt("user_id", id);
    await prefs.setString("user_name", name);
    await prefs.setString("user_email", email);
  }

  /// Obtiene los datos del usuario guardados en SharedPreferences
  static Future<Map<String, dynamic>?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getInt("user_id");

    if (id == null) return null;

    return {
      "id": id,
      "name": prefs.getString("user_name") ?? "",
      "email": prefs.getString("user_email") ?? "",
    };
  }

  /// Cierra sesión → limpia todo
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
