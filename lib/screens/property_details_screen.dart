import 'package:flutter/material.dart';
import 'package:real_estate_app/constants.dart';
import 'package:url_launcher/url_launcher.dart';

class PropertyDetailsScreen extends StatelessWidget {
  final String title;
  final String imageUrl;
  final String price;
  final String description;
  final String location;
  final String bedrooms;
  final String bathrooms;
  final String area;

  const PropertyDetailsScreen({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.price,
    required this.description,
    required this.location,
    required this.bedrooms,
    required this.bathrooms,
    required this.area,
  });

  // دالة الاتصال المباشر بالهاتف
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  // دالة فتح محادثة الواتساب برسالة جاهزة
  Future<void> _openWhatsApp(String phone, String propertyTitle) async {
    final message = Uri.encodeComponent('مرحباً، أنا مهتم بالعقار الخاص بك: "$propertyTitle" وأرغب في معرفة تفاصيل أكثر.');
    final Uri whatsappUri = Uri.parse('https://wa.me/$phone?text=$message');
    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kDarkColor,
      body: CustomScrollView(
        slivers: [
          // شريط الصور المتحرك والمتفاعل
          SliverAppBar(
            expandedHeight: 350.0,
            pinned: true,
            backgroundColor: kDarkColor,
            iconTheme: const IconThemeData(color: Colors.white),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    imageUrl,
                    fit: BoxFit.cover,
                  ),
                  // تدرج لوني خفيف فوق الصورة لإبراز زر الرجوع
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.black54, Colors.transparent],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // محتوى الصفحة وتفاصيل العقار
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(kDefaultPadding * 1.5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // السعر واسم العقار
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        price,
                        style: const TextStyle(
                          color: kPrimaryColor,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  
                  // العنوان والموقع
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.white70, size: 18),
                      const SizedBox(width: 4),
                      Text(
                        location,
                        style: const TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Divider(color: Colors.white24),
                  const SizedBox(height: 24),

                  // مميزات العقار (سريعة ومنظمة في كاردات)
                  const Text(
                    'مواصفات العقار',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildFeatureItem(Icons.king_bed, '$bedrooms غرف'),
                      _buildFeatureItem(Icons.bathtub, '$bathrooms حمامات'),
                      _buildFeatureItem(Icons.square_foot, area),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Divider(color: Colors.white24),
                  const SizedBox(height: 24),

                  // تفاصيل وصف العقار
                  const Text(
                    'التفاصيل والوصف',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    description,
                    style: const TextStyle(color: Colors.white70, fontSize: 15, height: 1.6),
                  ),
                  const SizedBox(height: 80), // مسافة عشان الـ Bottom Bar الثابت
                ],
              ),
            ),
          ),
        ],
      ),

      // شريط الاتصال السريع السفلي (Sticky Bottom Bar)
      bottomSheet: Container(
        padding: const EdgeInsets.all(kDefaultPadding),
        color: kSecondaryColor.withValues(alpha: 0.9),
        child: Row(
          children: [
            // زر الاتصال الهاتفي
            Expanded(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () => _openWhatsApp('+201000000000', title), // حط رقم الواتساب الحقيقي هنا
                icon: const Icon(Icons.chat, color: Colors.white),
                label: const Text('واتساب', style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
            const SizedBox(width: 16),
            // زر الواتساب الفوري
            Expanded(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () => _makePhoneCall('+201000000000'), // حط رقم الهاتف الحقيقي هنا
                icon: const Icon(Icons.call, color: kDarkColor),
                label: const Text('اتصل الآن', style: TextStyle(color: kDarkColor, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ودجت صغيرة لتصميم كاردات المواصفات
  Widget _buildFeatureItem(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: kSecondaryColor.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        children: [
          Icon(icon, color: kPrimaryColor, size: 28),
          const SizedBox(height: 8),
          Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}