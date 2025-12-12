class Role {
  final String id;
  final String name;
  final String description;
  final List<String> permissions;

  Role({
    required this.id,
    required this.name,
    required this.description,
    required this.permissions,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'permissions': permissions,
    };
  }

  factory Role.fromJson(Map<String, dynamic> json) {
    return Role(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      permissions: List<String>.from(json['permissions']),
    );
  }
}
