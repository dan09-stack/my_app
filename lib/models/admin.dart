
class Admin {
  final String id;
  String name;
  String email;
  String password;

  Admin({
    required this.id,
    this.name = 'admin',
    required this.email,
    required this.password,
  });
}