class ProductModel {
  late String id;
  late String name;
  late int code;
  late int qty;
  late int unitPrice;
  late String image;
  late int totalPrice;

  ProductModel.fromJson(Map<String, dynamic> productJson) {
    id = productJson["_id"];
    name = productJson["ProductName"];
    code = productJson["ProductCode"];
    qty = productJson["Qty"];
    unitPrice = productJson["UnitPrice"];
    image = productJson["Img"];
    totalPrice = productJson["TotalPrice"];
  }
}
