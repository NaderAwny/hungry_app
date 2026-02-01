class Sideoptionsmodel {
  int? id;
  String? name;
  String? image;
  Sideoptionsmodel({this.id, this.name, this.image});

  factory Sideoptionsmodel.fromJson(Map<String, dynamic> json) {
    return Sideoptionsmodel(
      name: json['name'] ?? "",
      id: json['id'] ?? "",
      image: json['image'] ?? "",
    );
  }
}
