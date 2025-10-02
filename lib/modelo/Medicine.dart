class Medicine {
  final String name;
  final String strength;

  Medicine({required this.name, required this.strength});

  factory Medicine.fromJson(Map<String, dynamic> json) {
    return Medicine(
      name: json["brand_name"] ??
          json["generic_name"] ??
          json["name"] ??
          "Sin nombre",
      strength: json["active_ingredients"] != null &&
              json["active_ingredients"].isNotEmpty
          ? json["active_ingredients"][0]["strength"] ?? ""
          : (json["strength"] ?? ""),
    );
  }
}
