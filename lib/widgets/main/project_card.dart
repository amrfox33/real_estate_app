import 'package:flutter/material.dart';
import 'package:real_estate_app/models/projects.dart';
import 'package:real_estate_app/screens/property_details_screen.dart'; // 1. استيراد صفحة التفاصيل
import '../../constants.dart';
import 'package:real_estate_app/l10n/localization_service.dart';

class ProjectCard extends StatelessWidget {
  const ProjectCard({
    Key? key,
    required this.project,
  }) : super(key: key);
  final Project project;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(kDefaultPadding),
      color: kSecondaryColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            project.image!,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: kDefaultPadding),
          Text(
            project.title!.tr(context),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: kDefaultPadding),
          Expanded(
            child: Text(
              project.description!.tr(context),
              style: const TextStyle(height: 1.5),
            ),
          ),
          const SizedBox(height: kDefaultPadding),
          TextButton(
            onPressed: () {
              // 2. الانتقال لصفحة تفاصيل العقار مع تمرير بيانات المشروع الفعلي
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PropertyDetailsScreen(
                    title: project.title!.tr(context),
                    imageUrl: project.image!,
                    price: "2,500,000 EGP", // السعر الافتراضي (يمكن ربطه بالموديل لاحقاً)
                    description: project.description!.tr(context),
                    location: "مدينة العبور، الحى الترفيهى", // الموقع الافتراضي
                    bedrooms: "3",
                    bathrooms: "2",
                    area: "180 متر مربع",
                  ),
                ),
              );
            },
            child: Text(
              'moreInfo'.tr(context),
              style: const TextStyle(color: kPrimaryColor),
            ),
          )
        ],
      ),
    );
  }
}