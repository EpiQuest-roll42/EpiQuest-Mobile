import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roll42/colors.dart';

import 'package:roll42/screens/login_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: MyApp()));
}

/// App class
class MyApp extends StatelessWidget {
  /// App constructor
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.interTextTheme(TextTheme.of(context))
        .copyWith(
          labelMedium: const TextStyle(
            fontSize: 14,
            color: AppColors.accentDefault,
          ),
          titleLarge: GoogleFonts.lora(
            textStyle: const TextStyle(
              fontSize: 28,
              fontWeight: .bold,
              color: AppColors.textPrimary,
            ),
          ),
        );

    final themeData = ThemeData(
      inputDecorationTheme: const InputDecorationTheme(
        floatingLabelAlignment: FloatingLabelAlignment.start,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        border: ShapedInputBorder(
          shape: RoundedRectangleBorder(
            side: BorderSide(color: AppColors.borderDefault),
            borderRadius: BorderRadiusGeometry.all(Radius.circular(8)),
          ),
        ),
        constraints: BoxConstraints(maxHeight: 48),
      ),
      outlinedButtonTheme: const OutlinedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(AppColors.backgroundRaised),
          foregroundColor: WidgetStatePropertyAll(AppColors.textPrimary),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              side: BorderSide(color: AppColors.borderDefault),
              borderRadius: BorderRadiusGeometry.all(Radius.circular(10)),
            ),
          ),
          fixedSize: WidgetStatePropertyAll(Size.fromHeight(48)),
        ),
      ),
      filledButtonTheme: const FilledButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(AppColors.accentDefault),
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
          foregroundColor: WidgetStatePropertyAll(textTheme.labelMedium?.color),
        ),
      ),
      checkboxTheme: CheckboxTheme.of(context).copyWith(
        fillColor: const .fromMap({
          WidgetState.selected: AppColors.accentDefault,
          WidgetState.any: Colors.transparent,
        }),
      ),
      colorScheme: .fromSeed(
        seedColor: AppColors.backgroundApp,
        surface: AppColors.backgroundApp,
      ),
    );

    return MaterialApp(
      title: 'Roll42',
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

  @override
  Widget build(BuildContext context) {
    return const LoginScreen();
  }
}
