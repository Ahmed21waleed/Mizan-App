class UserModel {
  final int? id;
  final String name;
  final String email;
  final String country;
  final double bankBalance;
  final double salary;

  UserModel({
    this.id,
    required this.name,
    required this.email,
    required this.country,
    required this.bankBalance,
    required this.salary,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'country': country,
      'bankBalance': bankBalance,
      'salary': salary,
    };
  }
}
