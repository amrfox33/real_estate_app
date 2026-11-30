import 'package:flutter/material.dart';
import 'package:real_estate_app/constants.dart';
// 1. استيراد خدمة الترجمة
import 'package:real_estate_app/l10n/localization_service.dart';

class ContactInfo extends StatelessWidget {
  const ContactInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 2. ربط العناوين والقيم بمفاتيح القاموس وتطبيق الترجمة الفورية
        buildContactInfo(
          context,
          title: 'address'.tr(context),
          text: 'stationStreet'.tr(context),
        ),
        buildContactInfo(
          context,
          title: 'country'.tr(context),
          text: 'austria'.tr(context),
        ),
        buildContactInfo(
          context,
          title: 'email'.tr(context),
          text: 'email@website.com', // الإيميل يظل كما هو
        ),
        buildContactInfo(
          context,
          title: 'mobile'.tr(context),
          text: '+43 123 456 789', // رقم الهاتف يظل كما هو
        ),
        buildContactInfo(
          context,
          title: 'website'.tr(context),
          text: 'my@website.com', // الموقع يظل كما هو
        ),
      ],
    );
  }

  Padding buildContactInfo(BuildContext context, {required String title, required String text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: kDefaultPadding / 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white),
          ),
          Text(text),
        ],
      ),
    );
  }
}