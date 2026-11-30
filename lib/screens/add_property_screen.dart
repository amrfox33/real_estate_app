import 'package:flutter/material.dart';
import 'package:real_estate_app/constants.dart';

class AddPropertyScreen extends StatefulWidget {
  const AddPropertyScreen({super.key});

  @override
  State<AddPropertyScreen> createState() => _AddPropertyScreenState();
}

class _AddPropertyScreenState extends State<AddPropertyScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers للتحكم في المدخلات
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kDarkColor,
      appBar: AppBar(
        title: const Text("إضافة عقار جديد", style: TextStyle(color: Colors.white)),
        backgroundColor: kSecondaryColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(kDefaultPadding),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildTextField("اسم العقار (مثل: شقة في العبور)", _titleController),
              const SizedBox(height: 16),
              _buildTextField("السعر (EGP)", _priceController, isNumber: true),
              const SizedBox(height: 16),
              _buildTextField("وصف تفصيلي للعقار", _descController, maxLines: 4),
              const SizedBox(height: 32),
              
              // زرار النشر (الاحترافي)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // هنا هنربط لاحقاً بـ Firebase عشان البيانات تتحفظ
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('تم إرسال عقارك للمراجعة بنجاح!')),
                      );
                    }
                  },
                  child: const Text("نشر العقار الآن", style: TextStyle(color: kDarkColor, fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ودجت لتصميم الحقول (Input Fields) بشكل موحد واحترافي
  Widget _buildTextField(String label, TextEditingController controller, {bool isNumber = false, int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: kSecondaryColor,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
      ),
      validator: (value) => value!.isEmpty ? 'هذا الحقل مطلوب' : null,
    );
  }
}