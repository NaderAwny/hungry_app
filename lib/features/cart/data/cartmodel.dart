class cartmodel {
  int? productid;
  int? quantity;
  double? levelspicy;
  List<int>? topping;
  List<int>? Sideoption;

  cartmodel({
    this.productid,
    this.quantity,
    this.Sideoption,
    this.levelspicy,
    this.topping,
  });
  Map<String, dynamic> tojson() => {
    'product_id': productid,
    'quantity': quantity,
    'spicy': levelspicy,
    'toppings': topping,
    'side_options': Sideoption,
  };
}

class cartreqestmodel {
  List<cartmodel> items;

  cartreqestmodel({required this.items});
  Map<String, dynamic> tojson() => {
    'items': items.map((e) => e.tojson()).toList(),
  };
}
