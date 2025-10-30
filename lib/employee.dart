class Employee {
  final String name;
  final String position;
  final String? phone;
  final String? email;
  final String? image;
  final String? bio;

  Employee({
    required this.name,
    required this.position,
    this.phone,
    this.email,
    this.image,
    this.bio,
  });
}
