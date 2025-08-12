class CartItem {
  int? id; // local DB id
  int productId;
  String title;
  double price;
  int quantity;
  String image;

  CartItem({
    this.id,
    required this.productId,
    required this.title,
    required this.price,
    required this.quantity,
    required this.image,
  });

  factory CartItem.fromMap(Map<String, dynamic> json) => CartItem(
    id: json['id'],
    productId: json['productId'],
    title: json['title'],
    price: json['price'],
    quantity: json['quantity'],
    image: json['image'],
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'productId': productId,
    'title': title,
    'price': price,
    'quantity': quantity,
    'image': image,
  };
}
