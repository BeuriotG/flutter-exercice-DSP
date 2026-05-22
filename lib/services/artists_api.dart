import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart';
import 'package:new_app/models/artist.dart';

class ArtistsApi {
  // Future équivaut à une Promise

  Future<List<Artist>> getAll() async {
    Uri uri = Uri.parse('http://127.0.0.1:3000/artists');
    try {
      final response = await get(uri);
      final dynamic decoded = jsonDecode(response.body);

      // Si l'API renvoie un tableau directement
      final List<dynamic> list = decoded is List ? decoded : decoded['data'];

      return list.map((json) => Artist.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch artists: $e');
    }
  }
}
