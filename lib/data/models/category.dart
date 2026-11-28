class Category {
  final String id;
  final String name;
  final int icon;
  final String color;
  final String type; // expense | income | both
  final bool isDefault;
  final bool isArchived;

  const Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    this.type = 'expense',
    this.isDefault = false,
    this.isArchived = false,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'icon': icon,
        'color': color,
        'type': type,
        'isDefault': isDefault,
        'isArchived': isArchived,
      };

  factory Category.fromJson(Map<String, dynamic> j) => Category(
        id: j['id'] as String,
        name: j['name'] as String,
        icon: j['icon'] as int,
        color: j['color'] as String,
        type: j['type'] as String? ?? 'expense',
        isDefault: j['isDefault'] as bool? ?? false,
        isArchived: j['isArchived'] as bool? ?? false,
      );
}
