import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/abonelik.dart';

class AbonelikDeposu {
  static const String _anahtar = 'abonelikler';

  Future<void> kaydet(List<Abonelik> liste) async {
    final prefs =
        await SharedPreferences.getInstance(); // hafıza nesnesine ulaş
    final jsonString = jsonEncode(
      liste.map((abonelik) => abonelik.toJson()).toList(),
    ); // listeyi JSON formatına çevir
    await prefs.setString(
      _anahtar,
      jsonString,
    ); // hafızaya kaydet ve await ile bekle
  }

  Future<List<Abonelik>> yukle() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString(_anahtar);

    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      final List<Abonelik> abonelikler = jsonList
          .map((json) => Abonelik.fromJson(json as Map<String, dynamic>))
          .toList();
      return abonelikler;
    } else {
      return [];
    }
  }
}
