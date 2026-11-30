import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:real_estate_app/constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // التعريفات الصحيحة (بدون تكرار)
  final ImagePicker _picker = ImagePicker();
  XFile? _selectedImage;

  // دالة اختيار الصورة مع طباعة تتبع للتأكد من التنفيذ
  Future<void> _pickImage() async {
    debugPrint("--- تم الضغط على زر اختيار الصورة ---");
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
      );
      
      if (image != null) {
        debugPrint("--- تم اختيار الصورة بنجاح: ${image.path} ---");
        setState(() {
          _selectedImage = image;
        });
      } else {
        debugPrint("--- المستخدم الغى اختيار الصورة ---");
      }
    } catch (e) {
      debugPrint("--- حدث خطأ أثناء فتح المعرض: $e ---");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kDarkColor,
      appBar: AppBar(
        title: const Text("ملفي الشخصي", style: TextStyle(color: Colors.white)),
        backgroundColor: kSecondaryColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(kDefaultPadding),
        child: Column(
          children: [
            // صورة المستخدم مع إمكانية الضغط عليها للاختيار والرفع
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: kPrimaryColor,
                    // لو فيه صورة مختارة، اعرضها، لو مفيش اعرض الأيقونة العادية
                    backgroundImage: _selectedImage != null
                        ? (kIsWeb
                            ? NetworkImage(_selectedImage!.path) as ImageProvider
                            : FileImage(File(_selectedImage!.path)))
                        : null,
                    child: _selectedImage == null
                        ? const Icon(Icons.person, size: 60, color: kDarkColor)
                        : null,
                  ),
                  // أيقونة صغيرة تدل على إمكانية تعديل الصورة
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: InkWell(
                      onTap: _pickImage,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: kPrimaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt,
                          size: 18,
                          color: kDarkColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "اضغط على الكاميرا لتغيير الصورة الشخصية",
              style: TextStyle(color: Colors.white60, fontSize: 12),
            ),
            const SizedBox(height: 20),
            
            // بيانات المستخدم
            _buildInfoCard("الاسم الكامل", "عمرو عاطف"),
            _buildInfoCard("البريد الإلكتروني", "amr.atef@example.com"),
            _buildInfoCard("رقم الهاتف", "010xxxxxxxx"),
            _buildInfoCard("العنوان", "مدينة العبور، محافظة القليوبية"),
            
            const SizedBox(height: 30),
            
            // زر التعديل
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: kPrimaryColor),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("تم تحديث البيانات بنجاح")),
                  );
                },
                child: const Text("حفظ التعديلات", style: TextStyle(color: kDarkColor, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ودجت لتصميم كروت عرض البيانات
  Widget _buildInfoCard(String label, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kSecondaryColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70)),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}