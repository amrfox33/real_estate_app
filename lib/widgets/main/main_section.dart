import 'package:flutter/material.dart';
import 'package:real_estate_app/screens/home_screen.dart';
import 'package:real_estate_app/widgets/main/home_banner.dart';
import 'package:real_estate_app/widgets/main/icon_info.dart';
import 'package:real_estate_app/widgets/main/projects.dart';

class MainSection extends StatelessWidget {
  const MainSection({super.key});

  @override
  Widget build(BuildContext context) {
    return HomeScreen(
      mainSection: SingleChildScrollView(
        child: Column(
          children: [
            // تم مسح الزرار المؤقت أبو كرة أرضية من هنا نهائياً
            const HomeBanner(),
            const IconInfo(),
            const Projects(),
          ],
        ),
      ),
    );
  }
}