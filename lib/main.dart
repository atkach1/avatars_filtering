import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'features/avatars/bindings/avatars_binding.dart';
import 'features/avatars/pages/avatars_screen.dart';
import '../generated/l10n.dart';

void main() {
  runApp(const AvatarsApp());
}

class AvatarsApp extends StatelessWidget {
  const AvatarsApp({super.key});

  @override
  Widget build(BuildContext context) {
    const fontFamily = "ItalianPlateNo2Expanded";
    return GetMaterialApp(
      title: 'Avatars',
      debugShowCheckedModeBanner: false,
      initialBinding: AvatarsBinding(),
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        fontFamily: fontFamily,
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: const ColorScheme.light(
          primary: Colors.black,
          secondary: Colors.black,
          tertiary: Colors.black,
          onPrimary: Colors.white,
          onSecondary: Colors.white,
        ),
        primaryTextTheme: const TextTheme(
          /// title
          titleLarge: TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.w700,
            color: Colors.black,
            height: 1.2,
            letterSpacing: 0,
            fontFamily: fontFamily,
          ),
        ),
        textTheme: TextTheme(
          displayLarge: TextStyle(
            fontSize: 57.0,
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontFamily: fontFamily,
          ),
          displayMedium: TextStyle(
            fontSize: 45.0,
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontFamily: fontFamily,
          ),

          // use it for: popup titles, ....
          headlineLarge: TextStyle(
            fontSize: 26,
            height: 1.2,
            fontWeight: FontWeight.w700,
            letterSpacing: 0,
            color: Colors.black,
            fontFamily: fontFamily,
          ),
          headlineSmall: TextStyle(
            fontSize: 22,
            height: 1.2,
            fontWeight: FontWeight.w700,
            letterSpacing: 0,
            color: Colors.black,
            fontFamily: fontFamily,
          ),
          titleMedium: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            height: 1.1,
            letterSpacing: 0,
            color: Colors.black,
            fontFamily: fontFamily,
          ),
          titleSmall: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            height: 1.4,
            letterSpacing: 0,
            color: Colors.black,
            fontFamily: fontFamily,
          ),
          labelLarge: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            height: 1.0,
            letterSpacing: 0,
            color: Colors.black,
            fontFamily: fontFamily,
          ),
          labelMedium: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            height: 1.0,
            letterSpacing: 0,
            color: Colors.black,
            fontFamily: fontFamily,
          ),
          labelSmall: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w400,
            height: 1.0,
            letterSpacing: 0,
            color: Colors.black,
            fontFamily: fontFamily,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(62)),
            minimumSize: const Size(160, 62),
            textStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 0,
              color: Colors.white,
              fontFamily: fontFamily,
            ),
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(62)),
            minimumSize: const Size(160, 62),
            textStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 0,
              color: Colors.black,
              fontFamily: fontFamily,
            ),
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            side: const BorderSide(color: Color(0xFFF2F4F6), width: 1.0),
          ),
        ),
        appBarTheme: const AppBarTheme(
          foregroundColor: Colors.black,
          backgroundColor: Colors.white,
          iconTheme: IconThemeData(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
        checkboxTheme: CheckboxThemeData(
          checkColor: WidgetStatePropertyAll(Colors.white),
          fillColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return Colors.black; // Color when selected
            }
            return Colors.transparent; // Default color
          }),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0)),
          side: const BorderSide(color: Color(0xFFCAD4DD), width: 1.0),
        ),
        progressIndicatorTheme: const ProgressIndicatorThemeData(color: Colors.black),
        textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: Colors.black)),
        bottomSheetTheme: BottomSheetThemeData(
          backgroundColor: Colors.white,
          modalBackgroundColor: Colors.white,
          modalBarrierColor: Colors.black.withAlpha(128),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          clipBehavior: Clip.antiAlias,
        ),
        chipTheme: ChipThemeData(
          elevation: 0,
          pressElevation: 0,
          labelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 0,
            color: Colors.black,
            height: 1.0,
            fontFamily: fontFamily,
          ),
          padding: EdgeInsets.zero,
          labelPadding: EdgeInsets.symmetric(horizontal: 10),
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
          side: const BorderSide(color: Color(0xFFF2F4F6), width: 1.0),
        ),
      ),
      home: const AvatarsScreen(),
    );
  }
}
