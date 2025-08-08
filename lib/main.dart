import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restodashboard/config.dart';
import 'package:restodashboard/provider/loading.dart';
import 'package:restodashboard/screens/splash_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  prefs = await SharedPreferences.getInstance();
  G_user_id_val = prefs?.getInt(G_user_id);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
        providers: [
          ChangeNotifierProvider<LoadingControl>(
            create: (context) => LoadingControl(),
          )
        ],
        child: MaterialApp(
          title: 'RestoDashBoard',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
            fontFamily: 'lamasan',
            useMaterial3: true,
          ),
          home: G_user_id_val == null
              ? const SplashScreen(islogining: false)
              : const SplashScreen(islogining: true),
        ));
  }
}
