class FoodModel {
  final int id;
  final String description;
  final String createdAt;

  FoodModel({
    required this.id,
    required this.description,
    required this.createdAt,
  });

  factory FoodModel.fromJson(Map<String, dynamic> json) {
    return FoodModel(
      id: json['id'] ?? 0,
      description: json['description'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'description': description,
      'created_at': createdAt,
    };
  }
}