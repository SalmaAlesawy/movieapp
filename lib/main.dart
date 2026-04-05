import 'package:flutter/material.dart';
import 'package:movieapp/core/Routes/PageRouteNames.dart';
import 'package:movieapp/core/Routes/app_router.dart';
import 'package:movieapp/modules/splash_screen/splashScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
    initialRoute: PageRouteNames.splash,
    onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
