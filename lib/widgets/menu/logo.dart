import 'package:flutter/material.dart';
import '../../constants.dart';
// 1. استيراد خدمة الترجمة
import 'package:real_estate_app/l10n/localization_service.dart';

class Logo extends StatelessWidget {
  const Logo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.23,
      child: Container(
        color: kSecondaryColor,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Spacer(flex: 2),
            Image(
              image: AssetImage('assets/images/logo.png'),
              width: 100.0,
            ),
            Spacer(),
            Text(
              // 2. ترجمة عنوان اللوجو
              'title'.tr(context),
              style: Theme.of(context).textTheme.titleSmall,
            ),
            Text(
              // 3. ترجمة الوصف التحتاني للوجو
              'modernHome'.tr(context),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.w200,
                height: 1.5,
              ),
            ),
            Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}