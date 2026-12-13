import 'package:flutter/material.dart';
import 'package:plants/providers/cart_provider.dart';
import 'package:plants/providers/register_provider.dart';
import 'package:provider/provider.dart';
import 'package:plants/providers/login_provider.dart';
import 'package:plants/providers/plant_provider.dart';
import 'package:plants/screens/screen_three.dart';
import 'screens/screen_one.dart';

void main() {

  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PlantProvider()),
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => RegisterProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ScreenOne(),
    );
  }
}