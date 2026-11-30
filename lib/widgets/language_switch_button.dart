import 'package:flutter/material.dart';
import 'package:country_flags/country_flags.dart';

class LanguageSwitchButton extends StatelessWidget {
  final bool isArabic;
  final ValueChanged<Locale?> onLanguageChanged;

  const LanguageSwitchButton({
    super.key,
    required this.isArabic,
    required this.onLanguageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<Locale>(
          value: isArabic ? const Locale('ar', '') : const Locale('en', ''),
          dropdownColor: const Color(0xFF1E1E28),
          icon: const Icon(Icons.arrow_drop_down, color: Colors.white, size: 18),
          isDense: true,
          items: [
            DropdownMenuItem(
              value: const Locale('ar', ''),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: CountryFlag.fromCountryCode(
                      'EG',
                      height: 14,
                      width: 20,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'العربية',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            DropdownMenuItem(
              value: const Locale('en', ''),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: CountryFlag.fromCountryCode(
                      'US',
                      height: 14,
                      width: 20,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'English',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ],
          onChanged: onLanguageChanged,
        ),
      ),
    );
  }
}