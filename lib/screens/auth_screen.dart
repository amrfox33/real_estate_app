import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../constants.dart';
import '../widgets/main/main_section.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  
  bool _isLogin = true; 
  bool _isLoading = false; 
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _acceptTerms = false;

  String _fullName = '';
  String _email = '';
  String _phone = '';
  String _address = '';
  String _password = '';
  String _confirmPassword = '';
  String _userType = 'client'; 

  // --- متغيرات ودالة اختيار الصورة الحقيقية ---
  XFile? _selectedImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );
      if (image != null) {
        setState(() {
          _selectedImage = image;
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('تم اختيار صورة البروفايل بنجاح!'),
              backgroundColor: Colors.green,
              duration: Duration(milliseconds: 1000),
            ),
          );
        }
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }
  // ----------------------------------------

  void _submit() async {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    if (!_isLogin && !_acceptTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يجب الموافقة على الشروط والأحكام أولاً'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    _formKey.currentState?.save();

    if (!_isLogin && _password != _confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('كلمتا المرور غير متطابقتين!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      setState(() {
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isLogin 
              ? 'تم تسجيل الدخول بنجاح للبريد: $_email' 
              : 'تم إنشاء الحساب بنجاح للأستاذ $_fullName في $_address (هاتف: $_phone)!'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainSection()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kDarkColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          _isLogin ? 'تسجيل الدخول' : 'إنشاء حساب جديد',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 450),
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.5),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // صورة البروفايل أو الأيقونة الافتتاحية
                  if (!_isLogin) ...[
                    GestureDetector(
                      onTap: _pickImage, // استدعاء دالة المعرض الحقيقية
                      child: Stack(
                        children: [
                          CircleAvatar(
                            radius: 45,
                            backgroundColor: Colors.white24,
                            backgroundImage: _selectedImage != null
                                ? (kIsWeb
                                    ? NetworkImage(_selectedImage!.path) as ImageProvider
                                    : FileImage(File(_selectedImage!.path)))
                                : null,
                            child: _selectedImage == null
                                ? const Icon(Icons.person, size: 50, color: Colors.white70)
                                : null,
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: kPrimaryColor,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.camera_alt, size: 16, color: kDarkColor),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                  ] else ...[
                    const Icon(Icons.real_estate_agent, size: 70, color: kPrimaryColor),
                    const SizedBox(height: 16),
                  ],

                  Text(
                    _isLogin ? 'مرحباً بك مجدداً!' : 'انضم إلينا كعضو مميز',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),

                  if (!_isLogin) ...[
                    TextFormField(
                      style: const TextStyle(color: Colors.white),
                      decoration: _inputDecoration('الاسم بالكامل', Icons.person),
                      validator: (value) => value == null || value.trim().isEmpty ? 'يرجى إدخال الاسم بالكامل' : null,
                      onSaved: (value) => _fullName = value ?? '',
                    ),
                    const SizedBox(height: 16),
                  ],

                  TextFormField(
                    style: const TextStyle(color: Colors.white),
                    keyboardType: TextInputType.emailAddress,
                    decoration: _inputDecoration('البريد الإلكتروني', Icons.email),
                    validator: (value) => value == null || !value.contains('@') ? 'يرجى إدخال بريد إلكتروني صحيح' : null,
                    onSaved: (value) => _email = value ?? '',
                  ),
                  const SizedBox(height: 16),

                  if (!_isLogin) ...[
                    TextFormField(
                      style: const TextStyle(color: Colors.white),
                      keyboardType: TextInputType.phone,
                      decoration: _inputDecoration('رقم الهاتف', Icons.phone),
                      validator: (value) => value == null || value.length < 10 ? 'يرجى إدخال رقم هاتف صحيح' : null,
                      onSaved: (value) => _phone = value ?? '',
                    ),
                    const SizedBox(height: 16),

                    TextFormField(
                      style: const TextStyle(color: Colors.white),
                      decoration: _inputDecoration('العنوان (المدينة / المنطقة)', Icons.location_on),
                      validator: (value) => value == null || value.trim().isEmpty ? 'يرجى إدخال العنوان' : null,
                      onSaved: (value) => _address = value ?? '',
                    ),
                    const SizedBox(height: 16),

                    DropdownButtonFormField<String>(
                      initialValue: _userType,
                      dropdownColor: kDarkColor,
                      style: const TextStyle(color: Colors.white),
                      decoration: _inputDecoration('نوع الحساب', Icons.badge),
                      items: const [
                        DropdownMenuItem(value: 'client', child: Text('بحث عن عقار (عميل)')),
                        DropdownMenuItem(value: 'agent', child: Text('معلن / وسيط عقاري')),
                      ],
                      onChanged: (val) => setState(() => _userType = val ?? 'client'),
                    ),
                    const SizedBox(height: 16),
                  ],

                  TextFormField(
                    style: const TextStyle(color: Colors.white),
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      labelText: 'كلمة المرور',
                      labelStyle: const TextStyle(color: Colors.white70),
                      prefixIcon: const Icon(Icons.lock, color: kPrimaryColor),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword ? Icons.visibility_off : Icons.visibility,
                          color: Colors.white60,
                        ),
                        onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Colors.white24),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: kPrimaryColor),
                      ),
                    ),
                    validator: (value) => value == null || value.length < 6 ? 'كلمة المرور يجب ألا تقل عن 6 أحرف' : null,
                    onSaved: (value) => _password = value ?? '',
                  ),
                  const SizedBox(height: 16),

                  if (!_isLogin) ...[
                    TextFormField(
                      style: const TextStyle(color: Colors.white),
                      obscureText: _obscureConfirmPassword,
                      decoration: InputDecoration(
                        labelText: 'تأكيد كلمة المرور',
                        labelStyle: const TextStyle(color: Colors.white70),
                        prefixIcon: const Icon(Icons.lock_outline, color: kPrimaryColor),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscureConfirmPassword ? Icons.visibility_off : Icons.visibility,
                            color: Colors.white60,
                          ),
                          onPressed: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: Colors.white24),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: kPrimaryColor),
                        ),
                      ),
                      validator: (value) => value == null || value.isEmpty ? 'يرجى تأكيد كلمة المرور' : null,
                      onSaved: (value) => _confirmPassword = value ?? '',
                    ),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Checkbox(
                          value: _acceptTerms,
                          activeColor: kPrimaryColor,
                          checkColor: kDarkColor,
                          onChanged: (val) => setState(() => _acceptTerms = val ?? false),
                        ),
                        const Expanded(
                          child: Text(
                            'أوافـق على الشروط والأحكام وسياسة الخصوصية',
                            style: TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ],

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: _isLoading ? null : _submit,
                      child: _isLoading
                          ? const CircularProgressIndicator(color: kDarkColor)
                          : Text(
                              _isLogin ? 'تسجيل الدخول' : 'إنشاء الحساب',
                              style: const TextStyle(
                                color: kDarkColor,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  TextButton(
                    onPressed: () => setState(() => _isLogin = !_isLogin),
                    child: Text(
                      _isLogin ? 'ليس لديك حساب؟ انشئ حساباً جديداً' : 'لديك حساب بالفعل؟ سجل دخولك',
                      style: const TextStyle(color: kPrimaryColor, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
      prefixIcon: Icon(icon, color: kPrimaryColor),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.white24),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: kPrimaryColor),
      ),
    );
  }
}