import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:myapp/core/constant/base_provider.dart';
import 'package:myapp/core/routes/route_name.dart';
import 'package:myapp/core/routes/routes_generator.dart';
import 'package:myapp/firebase_options.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => BaseProvider())],
      child: ScreenUtilInit(
        designSize: Size(360, 800),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
            title: "Education",
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              primaryColor: Color(0xFF02A0B2),
              scaffoldBackgroundColor: Color(0xFFFFFFFF),
              appBarTheme: AppBarTheme(
                color: Colors.white,
                surfaceTintColor: Colors.transparent,
              ),
              progressIndicatorTheme: const ProgressIndicatorThemeData(
                color: Color(0xFF02A0B2), // Set your primary color here
              ),
            ),
            initialRoute: RouteName.splash,
            onGenerateRoute: RoutesGenerator.generateRoute,
          );
        },
      ),
    );
  }
}

MaterialColor createMaterialColor(Color color) {
  List strengths = <double>[.05];
  Map<int, Color> swatch = {};
  final int r = color.red, g = color.green, b = color.blue;

  for (int i = 1; i < 10; i++) {
    strengths.add(0.1 * i);
  }
  for (var strength in strengths) {
    final double ds = 0.5 - strength;
    swatch[(strength * 1000).round()] = Color.fromRGBO(
      r + ((ds < 0 ? r : (255 - r)) * ds).round(),
      g + ((ds < 0 ? g : (255 - g)) * ds).round(),
      b + ((ds < 0 ? b : (255 - b)) * ds).round(),
      1,
    );
  }
  return MaterialColor(color.value, swatch);
}
