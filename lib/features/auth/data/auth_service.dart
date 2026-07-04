class AuthService {
  Future<bool> login({
    required String username,
    required String password,
  }) async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 1));

    if (username == "admin" && password == "1234") {
      return true;
    }

    return false;
  }
}
