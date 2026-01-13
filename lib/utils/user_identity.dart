import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

class UserIdentity {
  static const _key = 'user_uuid';
  static final _uuid = Uuid();

  static Future<String> getId() async {
    final prefs = await SharedPreferences.getInstance();
    String? id = prefs.getString(_key);

    if (id == null) {
      id = _uuid.v4(); // random UUID
      await prefs.setString(_key, id);
    }

    return id;
  }
}
