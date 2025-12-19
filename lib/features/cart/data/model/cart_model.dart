import 'package:giftly/features/cart/domain/entites/cart_entity.dart';

class CartModel extends CartEntity {
  CartModel({required super.id, required super.items, required super.orderSummary});
  factory CartModel.fromJson(Map<String, dynamic> Json) {
    return CartModel(id: Json['id'],
      items: Json['items']!=null? (Json['items'] as List)
          .map((e) => ItemCartModel.fromJson(e))
          .toList():null,
      orderSummary: Json['orderSammery'] != null && Json['orderSammery'] is Map<String, dynamic> ? OrderSummaryModel.fromJson(Json['orderSammery']) : null
      ,);
}}

class ItemCartModel extends ItemCart {
  ItemCartModel(
      {required super.id,
      required super.productId,
      required super.productName,
      required super.imageUrl,
      required super.price,
      required super.priceAfterSale,
      required super.type,
      required super.color,
      required super.size,
      required super.text,
      required super.date,
      required super.photos,
      required super.filePdf,
      required super.quantity,
      required super.maxData,
      required super.minData,
      required super.totalPrice});
  factory ItemCartModel.fromJson(Map<String, dynamic> Json) {
    return ItemCartModel(
        id: Json['id'],
        productId: Json['productId'],
        productName: Json['productName'],
        imageUrl: Json['imageUrl'],
        price: Json['price'],
        priceAfterSale: Json['priceAfterSale'],
        type: Json['type'],
        color: Json['color'],
        size: Json['size'],
        text: Json['text'],
        date: Json['date'],
        photos: Json["photos"] == null ? null : List<String>.from(Json["photos"]),
        filePdf: Json['filePdf'],
        quantity: Json['quantity'],
        maxData: Json['maxData'],
        minData: Json['minData'],
        totalPrice: Json['totalPrice']);
  }
}

class OrderSummaryModel extends OrderSummary {
  OrderSummaryModel(
      {required super.totalItems,
      required super.totalPriceBeforeDiscount,
      required super.shippingPrice,
      required super.totalPriceAfterDiscount,
      required super.finalTotal});

  factory OrderSummaryModel.fromJson(Map<String, dynamic> Json) {
    return OrderSummaryModel(
        totalItems: Json['totalItems'],
        totalPriceBeforeDiscount: Json['totalPriceBeforeDiscount'],
        shippingPrice: Json['shippingPrice'],
        totalPriceAfterDiscount: Json['totalPriceAfterDiscount'],
        finalTotal: Json['finalTotal']);
  }
}
