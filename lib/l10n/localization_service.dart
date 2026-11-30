import 'package:flutter/material.dart';
import 'app_localization.dart'; // الملف الذي أنشأناه سابقاً

class LocalizationService {
  // هذا هو "العقل" الذي سيترجم أي نص نمرره له
  static String translate(BuildContext context, String text) {
    // 1. يحاول إيجاد ترجمة جاهزة في القاموس
    String? translated = AppLocalization.of(context)?.translate(text);
    
    // 2. إذا لم يجدها (لو نسيت تضيفها في القاموس)، يُرجع النص الأصلي كما هو
    // لكي لا يظهر التطبيق فارغاً (هذا يجعلك تعمل بمرونة)
    return translated ?? text; 
  }
}
extension TranslationExtension on String {
  String tr(BuildContext context) {
    return LocalizationService.translate(context, this);
  }
}