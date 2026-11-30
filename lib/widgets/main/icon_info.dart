import 'package:flutter/material.dart';
import 'package:real_estate_app/constants.dart';
import 'package:real_estate_app/responsive.dart';
// استيراد خدمة الترجمة
import 'package:real_estate_app/l10n/localization_service.dart';

class IconInfo extends StatelessWidget {
  const IconInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(kDefaultPadding * 3),
      child: Responsive.isMobileLarge(context)
          ? Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    buildIconInfo(
                      context: context,
                      icon: Icons.supervisor_account,
                      text: '67+',
                      label: 'clients',
                    ),
                    buildIconInfo(
                      context: context,
                      icon: Icons.home,
                      text: '139+',
                      label: 'residentialUnits',
                    ),
                  ],
                ),
                SizedBox(height: kDefaultPadding * 3),
                Row(
                  children: [
                    buildIconInfo(
                      context: context,
                      icon: Icons.apartment,
                      text: '30+',
                      label: 'projects',
                    ),
                    buildIconInfo(
                      context: context,
                      icon: Icons.storefront, // أيقونة الوحدات التجارية
                      text: '13k+',
                      label: 'commercialUnits',
                    ),
                  ],
                )
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buildIconInfo(
                  context: context,
                  icon: Icons.supervisor_account,
                  text: '67+',
                  label: 'clients',
                ),
                buildIconInfo(
                  context: context,
                  icon: Icons.home,
                  text: '139+',
                  label: 'residentialUnits',
                ),
                buildIconInfo(
                  context: context,
                  icon: Icons.apartment,
                  text: '30+',
                  label: 'projects',
                ),
                buildIconInfo(
                  context: context,
                  icon: Icons.storefront, // أيقونة الوحدات التجارية
                  text: '13k+',
                  label: 'commercialUnits',
                ),
              ],
            ),
    );
  }

  Widget buildIconInfo({
    required BuildContext context,
    required IconData icon,
    required String text,
    required String label,
  }) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 50.0),
          const SizedBox(height: 10),
          Text(
            text,
            style: Theme.of(context)
                .textTheme
                .titleLarge!
                .copyWith(color: kPrimaryColor, fontSize: 30),
          ),
          const SizedBox(height: 4),
          Text(
            label.tr(context), // الترجمة تلقائية حسب اللغة الحالية
            textAlign: TextAlign.center, // توسيط النص لضمان التناسق
            maxLines: 2, // السماح بعرض النص على سطرين إذا لزم الأمر
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ],
      ),
    );
  }
}