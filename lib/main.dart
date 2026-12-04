import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roll42/i18n/strings.g.dart';

import 'screens/login_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ProviderScope(child: TranslationProvider(child: const MyApp())));
}

/// App class
class MyApp extends StatelessWidget {
  /// App constructor
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final textTheme = TextTheme.of(context).copyWith(
      labelMedium: const TextStyle(
        fontFamily: 'Inter',
        fontSize: 14,
        color: Color.fromARGB(255, 155, 28, 28),
      ),
      titleLarge: const TextStyle(
        fontFamily: 'Lora',
        fontSize: 28,
        color: Color.fromARGB(255, 43, 29, 20),
      ),
    );
    final themeData = ThemeData(
      inputDecorationTheme: const InputDecorationTheme(
        floatingLabelAlignment: FloatingLabelAlignment.start,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        border: ShapedInputBorder(
          shape: RoundedRectangleBorder(
            side: BorderSide(color: Color.fromARGB(255, 142, 123, 90)),
            borderRadius: BorderRadiusGeometry.all(Radius.circular(8)),
          ),
        ),
        constraints: BoxConstraints(maxHeight: 48),
      ),
      outlinedButtonTheme: const OutlinedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(
            Color.fromARGB(255, 234, 223, 201),
          ),
          foregroundColor: WidgetStatePropertyAll(
            Color.fromARGB(255, 43, 29, 20),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              side: BorderSide(color: Color.fromARGB(255, 142, 123, 90)),
              borderRadius: BorderRadiusGeometry.all(Radius.circular(10)),
            ),
          ),
          fixedSize: WidgetStatePropertyAll(Size.fromHeight(48)),
        ),
      ),
      filledButtonTheme: const FilledButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(
            Color.fromARGB(255, 155, 28, 28),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              // side: BorderSide(color: Color.fromARGB(1, 142, 123, 90)),
              borderRadius: BorderRadiusGeometry.all(Radius.circular(10)),
            ),
          ),
          fixedSize: WidgetStatePropertyAll(Size.fromHeight(48)),
        ),
      ),
      textTheme: textTheme,
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          // textStyle: WidgetStatePropertyAll(textTheme.labelMedium),
          foregroundColor: WidgetStatePropertyAll(textTheme.labelMedium?.color),
        ),
      ),
      checkboxTheme: CheckboxTheme.of(context).copyWith(
        fillColor: const .fromMap({
          WidgetState.selected: Color.fromARGB(255, 155, 28, 28),
          WidgetState.any: Colors.transparent,
        }),
      ),
      colorScheme: .fromSeed(
        seedColor: const Color.fromARGB(255, 244, 236, 221),
      ),
    );

    return MaterialApp(
      locale: TranslationProvider.of(context).flutterLocale,
      supportedLocales: AppLocaleUtils.supportedLocales,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      title: 'Flutter Demo',
      theme: themeData,
      home: const MyHomePage(),
    );
  }
}

/// Home page class
class MyHomePage extends StatefulWidget {
  /// Home page constructor
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool french = false;

  @override
  void initState() {
    super.initState();
    final localeString = french ? 'fr' : 'en';
    unawaited(LocaleSettings.setLocaleRaw(localeString));
  }

  Future<void> _switchLanguage() async {
    french = !french;
    final localeString = french ? 'fr' : 'en';
    await LocaleSettings.setLocaleRaw(localeString);
  }

  @override
  Widget build(BuildContext context) {
    return const LoginScreen();
  }
}
