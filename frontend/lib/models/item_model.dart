class CheckivaItem {
  final int? id;
  final String title;
  final String description;
  final bool isCompleted;
  final String createdAt;

  const CheckivaItem({
    this.id,
    required this.title,
    this.description = '',
    this.isCompleted = false,
    required this.createdAt,
  });

  factory CheckivaItem.fromJson(Map<String, dynamic> json) {
    return CheckivaItem(
      id: json['id'] as int?,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      isCompleted: (json['is_completed'] == true) || (json['is_completed'] == 1),
      createdAt: json['created_at'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'is_completed': isCompleted,
      'created_at': createdAt,
    };
  }

  Map<String, dynamic> toDbMap() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'is_completed': isCompleted ? 1 : 0,
      'created_at': createdAt,
    };
  }
}
