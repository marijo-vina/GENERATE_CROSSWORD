import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'widgets/crossword_puzzle_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://cdlxowlmygqjkynvafto.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNkbHhvd2xteWdxamt5bnZhZnRvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjIzOTc0MDAsImV4cCI6MjA3Nzk3MzQwMH0.097kCJh-8b_p38oxET_AumHMTQ77VPVZxr97_Rrq-sw',
  );

  runApp(
    ProviderScope(
      child: MaterialApp(
        title: 'Crossword Puzzle',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorSchemeSeed: Colors.blueGrey,
          brightness: Brightness.light,
        ),
        home: CrosswordPuzzleApp(),
      ),
    ),
  );
}
