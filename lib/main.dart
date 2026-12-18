import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:desktop_window/desktop_window.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:quickcounts/Traslation.dart';
import 'package:quickcounts/all/Deepseeck/app_bindings.dart';
import 'package:quickcounts/all/Deepseeck/veiw/views.dart';
import 'package:quickcounts/all/all/opiration/mysql_cnx.dart';
import 'package:quickcounts/api/user_sheets_api.dart';
import 'package:quickcounts/inscri/inss.dart';
import 'package:firedart/firedart.dart';
import 'package:quickcounts/veiw/welcome%20page.dart';
import 'package:quickcounts/vesrion_check/application.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize GetStorage
  await GetStorage.init();
  final box = GetStorage();

  // Try to load language from both GetStorage and SharedPreferences
  String savedLang = box.read('language') ?? 'en';

  // Also check SharedPreferences as fallback
  final prefs = await SharedPreferences.getInstance();
  final prefLang = prefs.getString('language') ?? prefs.getString('langage');
  if (prefLang != null) {
    savedLang = prefLang;
    // Sync to GetStorage
    box.write('language', savedLang);
  }

  Firestore.initialize("desktop-58887");

  await DesktopWindow.resetMaxWindowSize();
  await DesktopWindow.toggleFullScreen();
  await DesktopWindow.setFullScreen(true);

  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.red,
  ));

  print('🌐 Starting with language: $savedLang'); // Debug log

  runApp(MyApp(savedLang: savedLang));
}

class MyApp extends StatefulWidget {
  final String savedLang;
  const MyApp({Key? key, required this.savedLang}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  double alphaa = 100;
  var bluee = 12;
  var greeen = 142;
  var reed = 240;
  List test_version = [];
  double version = 1.2;

  @override
  void initState() {
    super.initState();
    getall();
    // Set the initial locale immediately
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.updateLocale(Locale(widget.savedLang));
    });
  }

  getall() async {
    SharedPreferences aplpha = await SharedPreferences.getInstance();
    setState(() {
      alphaa = aplpha.getDouble("alpha") ?? 100;
      bluee = aplpha.getInt("blue") ?? 12;
      reed = aplpha.getInt("red") ?? 240;
      greeen = aplpha.getInt("green") ?? 142;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
      child: AdaptiveTheme(
        light: ThemeData(
          brightness: Brightness.light,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        dark: ThemeData(
          brightness: Brightness.dark,
          useMaterial3: false,
          pageTransitionsTheme: PageTransitionsTheme(
            builders: {
              TargetPlatform.windows: ZoomPageTransitionsBuilder(),
            },
          ),
          primarySwatch: Colors.amber,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        initial: AdaptiveThemeMode.light,
        builder: (theme, darkTheme) => GetMaterialApp(
          title: 'QuickStock',
          translations: MyTranslations(),
          locale: Locale(widget.savedLang), // Use saved language
          fallbackLocale: const Locale('en', 'US'),
          theme: ThemeData(useMaterial3: false),
          darkTheme: darkTheme,
          debugShowCheckedModeBanner: false,
          home: WelcomeScreen(), // Your initial screen
        ),
      ),
    );
  }
}