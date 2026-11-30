import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:real_estate_app/constants.dart';
// 1. استيراد خدمة الترجمة
import 'package:real_estate_app/l10n/localization_service.dart';

class Goals extends StatelessWidget {
  const Goals({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: kDefaultPadding),
          child: Text(
            // 2. ترجمة كلمة Goals الرئيسية
            'goals'.tr(context),
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
        // 3. ربط كل هدف بالمفتاح الخاص به في القاموس
        buildGoals(context, text: 'planningStage'.tr(context)),
        buildGoals(context, text: 'development'.tr(context)),
        buildGoals(context, text: 'executionPhase'.tr(context)),
        buildGoals(context, text: 'newWayToLiving'.tr(context)),
      ],
    );
  }

  Padding buildGoals(BuildContext context, {required String text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: kDefaultPadding / 2),
      child: Row(
        children: [
          SvgPicture.asset('assets/icons/check.svg'),
          SizedBox(width: kDefaultPadding / 2),
          Text(text),
        ],
      ),
    );
  }
}