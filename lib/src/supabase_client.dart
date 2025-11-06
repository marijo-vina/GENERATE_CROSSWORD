import 'package:supabase_flutter/supabase_flutter.dart';

Future<List<String>> getPalabrasFromSupabase() async {
  final supabase = Supabase.instance.client;
  final response = await supabase.from('palabras').select('palabra');

  final List<String> palabras = [];
  for (final row in response as List) {
    palabras.add(row['palabra'] as String);
  }

  return palabras;
}
