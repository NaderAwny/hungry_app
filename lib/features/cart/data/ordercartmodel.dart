class GetCartResponse {
  final int code;
  final String message;
  final OrderCartModel data;

  GetCartResponse({
    required this.code,
    required this.message,
    required this.data,
  });

  factory GetCartResponse.fromJson(Map<String, dynamic> json) {
    return GetCartResponse(
      code: json['code'] ?? 0,
      message: json['message'] ?? "",
      data: OrderCartModel.fromJson(json['data'] ?? {}),
    );
  }
}

// ---------------------------------------------------

class OrderCartModel {
  final int id;
  final String totalPrice;
  final List<OrderItemModel> items;

  OrderCartModel({
    required this.id,
    required this.totalPrice,
    required this.items,
  });

  factory OrderCartModel.fromJson(Map<String, dynamic> json) {
    return OrderCartModel(
      id: json['id'] ?? 0,
      totalPrice: json['total_price']?.toString() ?? "0",
      items: (json['items'] as List? ?? [])
          .map((e) => OrderItemModel.fromJson(e))
          .toList(),
    );
  }
}

// ---------------------------------------------------

class OrderItemModel {
  final int itemId;
  final int productId;
  final String name;
  final String image;
  int quantity;
  final String price;
  final String spicy;
  final List<ToppingModel> toppings;
  final List<SideOptionModel> sideOptions;

  OrderItemModel({
    required this.itemId,
    required this.productId,
    required this.name,
    required this.image,
    required this.quantity,
    required this.price,
    required this.spicy,
    required this.toppings,
    required this.sideOptions,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      itemId: json['item_id'] ?? 0,
      productId: json['product_id'] ?? 0,
      name: json['name'] ?? "",
      image: json['image'] ?? "",
      quantity: json['quantity'] ?? 0,
      price: json['price']?.toString() ?? "0",
      spicy: json['spicy']?.toString() ?? "0",

      toppings: (json['toppings'] as List? ?? [])
          .map((e) => ToppingModel.fromJson(e))
          .toList(),

      sideOptions: (json['side_options'] as List? ?? [])
          .map((e) => SideOptionModel.fromJson(e))
          .toList(),
    );
  }
}

// ---------------------------------------------------

class ToppingModel {
  final int id;
  final String name;
  final String image;

  ToppingModel({required this.id, required this.name, required this.image});

  factory ToppingModel.fromJson(Map<String, dynamic> json) {
    return ToppingModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? "",
      image: json['image'] ?? "",
    );
  }
}

// ---------------------------------------------------

class SideOptionModel {
  final int id;
  final String name;
  final String image;

  SideOptionModel({required this.id, required this.name, required this.image});

  factory SideOptionModel.fromJson(Map<String, dynamic> json) {
    return SideOptionModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? "",
      image: json['image'] ?? "",
    );
  }
}
