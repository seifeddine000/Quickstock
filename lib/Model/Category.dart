class Category {
  int id;
  String name;
  String description;

  Category({required this.id, required this.name, required this.description});

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: int.parse(json['id'].toString()),
    name: json['name'],
    description: json['description'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    'id': id.toString(),
    'name': name,
    'description': description,
  };
}
