class Category {
  final int? id;
  final String name;
  final String iconName;
  final String color;

  Category({
    this.id,
    required this.name,
    required this.iconName,
    required this.color
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'iconName': iconName,
    'color': color
  };

  static Category fromMap(Map<String, dynamic> map) => Category(
    id: map['id'] as int?,
    name: map['name'] as String,
    iconName: map['iconName'] as String,
    color: map['color'] as String,
  );
}
