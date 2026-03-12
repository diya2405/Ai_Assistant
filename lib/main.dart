import 'package:ai_chat_generate_image_translatelanguage/screen/SplashScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

void main() async {
  runApp(const MyApp());
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp , DeviceOrientation.portraitDown]);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          elevation: 5,
          iconTheme: const IconThemeData(color: Colors.blue , size: 30 ),
          centerTitle: true,
          backgroundColor: Colors.white,
          titleTextStyle: TextStyle(
                color: Colors.blue, fontSize: 25, fontWeight: FontWeight.w500),
          ),
      ),
      home: Splashscreen() ,
    );
  }
}


