import 'package:flutter/material.dart';
import 'package:flutter_money_tracking_app/screenUI/splash_screen_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  await Supabase.initialize(
    url: 'https://ygvcifqmhrwmybjarmhi.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InlndmNpZnFtaHJ3bXliamFybWhpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjMxMjcyNjIsImV4cCI6MjA3ODcwMzI2Mn0.TySFcC-90BBAfi987ZnHydKmjNalkeCtxO1jcOSUpkU',
  );

  runApp(MoneyTracking());
}

class MoneyTracking extends StatefulWidget {
  const MoneyTracking({super.key});

  @override
  State<MoneyTracking> createState() => _MoneyTrackingState();
}

class _MoneyTrackingState extends State<MoneyTracking> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SplashScreenUi(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.kanitTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
    );
  }
}
