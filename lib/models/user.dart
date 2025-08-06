class User {

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.language,
    required this.profileImage,
  });
  final int id;
  final String name;
  final String email;
  final String language;
  final String profileImage;

  User copyWith({
    int? id,
    String? name,
    String? email,
    String? language,
    String? profileImage,
  }) => User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      language: language ?? this.language,
      profileImage: profileImage ?? this.profileImage,
    );

  Map<String, dynamic> toMap() => {
      'id': id,
      'name': name,
      'email': email,
      'language': language,
      'profileImage': profileImage,
    };

  factory User.fromMap(Map<String, dynamic> map) => User(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      language: map['language'],
      profileImage: map['profileImage'],
    );
}
