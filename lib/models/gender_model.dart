class Gender {
  String name;
  String gender;
  double probability;
  int count;

  Gender({
      required this.name,
      required this.gender,
      required this.probability,
      required this.count,
  });

  factory Gender.fromJson(Map<String, dynamic> json) {
    return Gender(
      name: json['name'] ?? '',
      gender: json['gender'],
      probability: (json['probability'] ?? 0).toDouble(),
      count: json['count'] ?? 0,
    );
  }
}