import 'package:supabase_flutter/supabase_flutter.dart';

Future<List<Map<String, dynamic>>> fetchBooks() async {
    final response = await Supabase.instance.client
        .from('Books')
        .select();

    return response;
  }

Future<List<Map<String, dynamic>>> fetchLogos() async {
  final response = await Supabase.instance.client
      .from('Logos')
      .select('logo_url');
  return response;
}

Future<List<Map<String, dynamic>>> fetchVendors() async {
    final response = await Supabase.instance.client
        .from('Logos')
        .select(); 
    return List<Map<String, dynamic>>.from(response);
  }