import 'package:flutter/material.dart';

const Color pastelBackground = Color(0xFFF0E7E0);
const Color pastelCard = Color(0xFFF7F2EE);
const Color pastelAccent = Color(0xFFEAA1A1);
const Color pastelSecondary = Color(0xFFCFC0B6);
const Color pastelGreen = Color(0xFFB9E4C9);

ThemeData buildEternaTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: pastelBackground,
    fontFamily: 'Arial',
    primaryColor: pastelAccent,
    colorScheme: ColorScheme.fromSeed(seedColor: pastelAccent).copyWith(
      primary: pastelAccent,
      background: pastelBackground,
      surface: pastelCard,
      secondary: pastelGreen,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: pastelCard,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.grey[800]),
      titleTextStyle: TextStyle(fontFamily: 'Arial', fontSize: 18, fontWeight: FontWeight.w700, color: Colors.black87),
    ),
    textTheme: TextTheme(
      // atualizados para os nomes modernos do TextTheme
      headlineSmall: TextStyle(fontFamily: 'Arial', fontWeight: FontWeight.bold),
      bodyMedium: TextStyle(fontFamily: 'Arial'),
    ),
    cardTheme: CardTheme(
      color: pastelCard,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      elevation: 2,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: pastelAccent,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: EdgeInsets.symmetric(vertical: 14),
      ),
    ),
  );
}

// Pequeno helper para um card arredondado consistente
Widget roundedCard({required Widget child, EdgeInsets? padding}) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    child: Padding(padding: padding ?? const EdgeInsets.all(12), child: child),
  );
}