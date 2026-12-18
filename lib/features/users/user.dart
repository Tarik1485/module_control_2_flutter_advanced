class UserAddress {
  final String street;
  final String suite;
  final String city;
  final String zipcode;

  const UserAddress({
    required this.street,
    required this.suite,
    required this.city,
    required this.zipcode,
  });

  factory UserAddress.fromJson(Map<String, dynamic> json) {
    return UserAddress(
      street: json['street'] as String? ?? '',
      suite: json['suite'] as String? ?? '',
      city: json['city'] as String? ?? '',
      zipcode: json['zipcode'] as String? ?? '',
    );
  }
}

class User {
  final int id;
  final String name;
  final String username;
  final String email;
  final UserAddress address;

  const User({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.address,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    final addressJson = json['address'];

    return User(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      username: json['username'] as String? ?? '',
      email: json['email'] as String? ?? '',
      address: UserAddress.fromJson(
        addressJson is Map<String, dynamic> ? addressJson : {},
      ),
    );
  }
}
