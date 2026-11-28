import 'package:flutter/material.dart';
import 'package:pookie_chat/services/supabase_config.dart';
import 'package:pookie_chat/views/landingpage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: SupabaseConfig.url,
    publishableKey: SupabaseConfig.anonKey,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pookie Chat',
      debugShowCheckedModeBanner: false,
      home: Landingpage(),
    );
  }
}
