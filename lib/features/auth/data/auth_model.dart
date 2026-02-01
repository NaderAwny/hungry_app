class UserModel {
  final String name;
  final String email;
  String? image;
  final String? token;
  final String? address;
  final String? visa;
  UserModel({
    required this.name,
    required this.email,
    this.address,
    this.image,
    this.token,
    this.visa,
  });
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] ?? "man",
      email: json['email'] ?? "",
      image: json['image'] ?? "",
      address: json['address'],
      token: json['token'] ?? "",
      visa: json['Visa'],
    );
  }
}
