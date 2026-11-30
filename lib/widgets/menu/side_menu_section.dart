import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:real_estate_app/constants.dart';
import 'package:real_estate_app/widgets/menu/contact_info.dart';
import 'package:real_estate_app/widgets/menu/goals.dart';
import 'package:real_estate_app/l10n/localization_service.dart';
import 'package:real_estate_app/widgets/language_switch_button.dart';
import 'package:real_estate_app/main.dart';
import 'package:real_estate_app/screens/auth_screen.dart'; // شاشة تسجيل الدخول

import 'logo.dart';

class SideMenuSection extends StatelessWidget {
  const SideMenuSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            const Logo(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(kDefaultPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ContactInfo(),
                    const Divider(),
                    const Goals(),
                    
                    // زرار الحساب وتسجيل الدخول الجديد
                    ListTile(
                      leading: const Icon(Icons.person_outline, color: Colors.white70),
                      title: const Text('حسابي / دخول', style: TextStyle(color: Colors.white)),
                      onTap: () {
                        Navigator.pop(context); // قفل القائمة الجانبية
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AuthScreen()),
                        );
                      },
                    ),
                    const Divider(),

                    const SizedBox(height: kDefaultPadding),
                    TextButton(
                      onPressed: () {},
                      child: FittedBox(
                        child: Row(
                          children: [
                            SvgPicture.asset('assets/icons/download.svg'),
                            const SizedBox(width: kDefaultPadding / 2),
                            Text(
                              'downloadBrochure'.tr(context),
                              style: TextStyle(
                                  color: Theme.of(context)
                                      .textTheme
                                      .bodyLarge!
                                      .color),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: kDefaultPadding * 2),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      color: kSecondaryColor,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: SvgPicture.asset('assets/icons/linkedin.svg'),
                              ),
                              IconButton(
                                onPressed: () {},
                                icon: SvgPicture.asset('assets/icons/github.svg'),
                              ),
                              IconButton(
                                onPressed: () {},
                                icon: SvgPicture.asset('assets/icons/twitter.svg'),
                              ),
                              IconButton(
                                onPressed: () {},
                                icon: SvgPicture.asset('assets/icons/dribble.svg'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: LanguageSwitchButton(
                              isArabic: Localizations.localeOf(context).languageCode == 'ar',
                              onLanguageChanged: (Locale? newLocale) {
                                if (newLocale != null) {
                                  MyApp.setLocale(context, newLocale);
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}