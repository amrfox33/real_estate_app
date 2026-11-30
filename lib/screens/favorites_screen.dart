import 'package:flutter/material.dart';
import 'package:real_estate_app/constants.dart';
import 'package:real_estate_app/models/projects.dart';
import 'package:real_estate_app/screens/property_details_screen.dart';
import 'package:real_estate_app/l10n/localization_service.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Project> favoriteProjects; // قائمة العقارات المفضلة التي تم حفظها

  const FavoritesScreen({
    super.key,
    required this.favoriteProjects,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kDarkColor,
      appBar: AppBar(
        backgroundColor: kSecondaryColor,
        title: const Text(
          "العقارات المفضلة",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: favoriteProjects.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.favorite_border, size: 80, color: Colors.white38),
                  SizedBox(height: 16),
                  Text(
                    "لا توجد عقارات في المفضلة حالياً",
                    style: TextStyle(color: Colors.white70, fontSize: 18),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(kDefaultPadding),
              itemCount: favoriteProjects.length,
              itemBuilder: (context, index) {
                final project = favoriteProjects[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: kDefaultPadding),
                  decoration: BoxDecoration(
                    color: kSecondaryColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        project.image!,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      project.title!.tr(context),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        project.description!.tr(context),
                        style: const TextStyle(color: Colors.white70),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, color: kPrimaryColor, size: 16),
                    onTap: () {
                      // الانتقال لصفحة تفاصيل العقار عند الضغط عليه من المفضلة
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PropertyDetailsScreen(
                            title: project.title!.tr(context),
                            imageUrl: project.image!,
                            price: "2,500,000 EGP",
                            description: project.description!.tr(context),
                            location: "مدينة العبور",
                            bedrooms: "3",
                            bathrooms: "2",
                            area: "180 متر مربع",
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}