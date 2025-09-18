class AuthService {
  static final Map<String, String> _users = {
    "usuario1": "1234",
    "admin": "admin123",
  };

  static bool validateUser(String user, String pass) {
    return _users.containsKey(user) && _users[user] == pass;
  }

  static bool userExists(String user) {
    return _users.containsKey(user);
  }

  static void registerUser(String user, String pass) {
    _users[user] = pass;
  }
}