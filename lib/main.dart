import 'package:flutter/material.dart';
import 'widgets/shared.dart';
import 'screens/login_page.dart'; // ajuste para o nome correto no repo

void main() {
  runApp(EternaApp());
}

class EternaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Eterna Livraria',
      debugShowCheckedModeBanner: false,
      theme: buildEternaTheme(),
      initialRoute: '/login',
      routes: {
        '/login': (_) => LoginPage(),
        '/register': (_) => RegisterPage(),
        '/home': (_) => HomePage(),
        '/details': (_) => BookDetailsPage(),
      },
    );
  }
}
  