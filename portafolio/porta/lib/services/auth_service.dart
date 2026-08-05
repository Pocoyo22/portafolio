import '../storage/secure_storage_service.dart';

class AuthService {
  final SecureStorageService _storage;

  AuthService({required SecureStorageService storage}) : _storage = storage;

  Future<bool> login(String email, String password) async {

    if (email == "prueba@gmail.com" && password == "123456") {
      const token = "jwt_token_example";

      await _storage.saveToken(token);

      return true;
    }
    return false;
  }

  Future<void> logout() async {
    await _storage.deleteToken();
  }

  Future<String?> getToken() async {
    return await _storage.getToken();
  }
}
