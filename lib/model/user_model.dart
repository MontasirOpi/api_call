class User {
  final int? id;
  final String name;
  final String email;
  final String? username;
  final String? phone;
  final String? website;

  User({
    this.id,
    required this.name,
    required this.email,
    this.username,
    this.phone,
    this.website,
  });

  // Convert JSON to User object
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int?,
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      username: json['username'] as String?,
      phone: json['phone'] as String?,
      website: json['website'] as String?,
    );
  }

  // Convert User object to JSON
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      if (username != null) 'username': username,
      if (phone != null) 'phone': phone,
      if (website != null) 'website': website,
    };
  }

  // Copy with method for updates
  User copyWith({
    int? id,
    String? name,
    String? email,
    String? username,
    String? phone,
    String? website,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      username: username ?? this.username,
      phone: phone ?? this.phone,
      website: website ?? this.website,
    );
  }

  @override
  String toString() {
    return 'User{id: $id, name: $name, email: $email}';
  }
}
