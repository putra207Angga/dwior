class Routes {
  static Future<String> get initialRoute async {
    return login;
  }

  static const home = '/home';
  static const login = '/login';
  static const cashier = '/cashier';
  static const admin = '/admin';
  static const kitchen = '/kitchen';
}
