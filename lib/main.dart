import 'package:flutter/material.dart';
import 'package:simlivros/rotas.dart';
import 'package:simlivros/telas/tela_principal.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: AppRoutes.home,

      onGenerateRoute: AppRoutes.generateRoute,
    );
  }
}

