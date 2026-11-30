import '../models/user_model.dart';

class UserService {
  static UserModel? _localCurrentUser;

  Future<void> saveUser(UserModel user) async {
    _localCurrentUser = user;
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<UserModel?> getUser(String uid) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _localCurrentUser;
  }
}