/// Modèle utilisateur (simulé).
class User {
  final String id;
  final String email;
  final String name;
  final UserRole role;
  final String token; // JWT simulé
  final DateTime createdAt;

  const User({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    required this.token,
    required this.createdAt,
  });

  bool get isDonor => role == UserRole.donor;
  bool get isBeneficiary => role == UserRole.beneficiary;

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'name': name,
        'role': role.name,
        'token': token,
        'createdAt': createdAt.toIso8601String(),
      };

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json['id'] as String,
        email: json['email'] as String,
        name: json['name'] as String,
        role: UserRole.values.firstWhere(
          (e) => e.name == json['role'],
          orElse: () => UserRole.beneficiary,
        ),
        token: json['token'] as String? ?? '',
        createdAt: DateTime.parse(json['createdAt'] as String),
      );

  @override
  String toString() => 'User(id: $id, email: $email, role: $role)';
}

enum UserRole { donor, beneficiary }
