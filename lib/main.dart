// import 'dart:js_interop';

import 'package:flutter/material.dart';
import 'package:flutter_task_app/views/splash_screen_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


void main() async {

  /// การทำงานกับ supebase
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://jprhdvggarlccuoipiwy.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImpwcmhkdmdnYXJsY2N1b2lwaXd5Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzQ0OTgzNTQsImV4cCI6MjA5MDA3NDM1NH0.oEjIZ8Hqtx_nhjBZ70V6lIuLg99PDQwaw1Q0boJmPmE',
  );



  runApp(FlutterTaskV1App());
}

class FlutterTaskV1App extends StatefulWidget {
  const FlutterTaskV1App({super.key});

  @override
  State<FlutterTaskV1App> createState() => _FlutterTaskV1AppState();
}

class _FlutterTaskV1AppState extends State<FlutterTaskV1App> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreenUi(),
      theme: ThemeData(
        textTheme: GoogleFonts.promptTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
    );
  }
}
