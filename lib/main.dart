import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_core/firebase_core.dart'; // 1. استيراد فايربيز
import 'package:real_estate_app/constants.dart';
import 'package:real_estate_app/screens/auth_screen.dart';
import 'package:real_estate_app/l10n/app_localization.dart';

void main() async { 
  WidgetsFlutterBinding.ensureInitialized();
  
  // 2. تهيئة فايربيز قبل تشغيل التطبيق
  await Firebase.initializeApp();
  
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  static void setLocale(BuildContext context, Locale newLocale) {
    _MyAppState? state = context.findAncestorStateOfType<_MyAppState>();
    state?.changeLanguage(newLocale);
  }

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale? _locale;

  void changeLanguage(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Real Estate',
      
      locale: _locale,
      
      supportedLocales: const [
        Locale('en', ''), 
        Locale('ar', ''), 
      ],
      
      localizationsDelegates: const [
        AppLocalization.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      localeResolutionCallback: (deviceLocale, supportedLocales) {
        for (var locale in supportedLocales) {
          if (deviceLocale != null &&
              deviceLocale.languageCode == locale.languageCode) {
            return deviceLocale;
          }
        }
        return supportedLocales.first;
      },

      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.ltr,
          child: child ?? const Material(
            color: kBgColor,
            child: Center(
              child: CircularProgressIndicator(color: kPrimaryColor),
            ),
          ),
        );
      },

      theme: ThemeData.dark().copyWith(
        primaryColor: kPrimaryColor,
        scaffoldBackgroundColor: kBgColor,
        canvasColor: kBgColor,
        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme)
            .apply(bodyColor: Colors.white)
            .copyWith(
              bodyLarge: const TextStyle(color: kBodyTextColor),
              bodyMedium: const TextStyle(color: kBodyTextColor),
            ),
      ),
      
      // شاشة التسجيل بتاعتك
      home: const AuthScreen(),
    );
  }
}