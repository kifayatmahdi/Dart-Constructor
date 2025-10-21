
class User {
  final String id;
  final String name;
  final String email;

  // Default constructor (with required named params)
  User({
    required this.id,
    required this.name,
    required this.email,
  });

  // Named constructor for guest user
  User.guest()
      : id = '0',
        name = 'Guest',
        email = 'guest@example.com';

  // Factory constructor (often used for JSON or conditional creation)
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
    );
  }

  // toJson method (important for saving data)
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
  };

  // Const constructor (useful when values are compile-time constants)
  const User.constant({
    this.id = '999',
    this.name = 'Const User',
    this.email = 'const@example.com',
  });
}