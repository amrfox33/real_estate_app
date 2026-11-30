import '../models/user_model.dart';
import 'user_service.dart';

class AuthService {
  final UserService _userService = UserService();

  UserModel? _currentLocalUser;

  UserModel? get currentUser => _currentLocalUser;

  // 1. تسجيل حساب جديد محلياً
  Future<void> signUp({
    required String email,
    required String password,
    required String fullName,
    String phone = '',
  }) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));

      UserModel newUser = UserModel(
        uid: DateTime.now().millisecondsSinceEpoch.toString(),
        fullName: fullName,
        email: email,
        phone: phone,
        joinedAt: DateTime.now(),
      );

      await _userService.saveUser(newUser);
      _currentLocalUser = newUser;
    } catch (e) {
      rethrow;
    }
  }

  // 2. تسجيل الدخول محلياً
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      
      UserModel? existingUser = await _userService.getUser('1');
      
      if (existingUser != null) {
        _currentLocalUser = existingUser; // تم التصحيح هنا بنجاح
      } else {
        _currentLocalUser = UserModel(
          uid: '1',
          fullName: 'أمر عاطف',
          email: email,
          phone: '01012345678',
          joinedAt: DateTime.now(),
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  // 3. تسجيل الخروج
  Future<void> signOut() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _currentLocalUser = null;
  }
}