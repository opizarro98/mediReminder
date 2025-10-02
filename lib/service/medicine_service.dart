import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:myapp/modelo/Medicine.dart';

class MedicineService {
  static const String apiUrl = "https://api.fda.gov/drug/ndc.json?limit=100";

  Future<List<Medicine>> fetchMedicines() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> results = data['results'];
      return results.map((item) => Medicine.fromJson(item)).toList();
    } else {
      throw Exception("Error al cargar medicinas desde API");
    }
  }
}
