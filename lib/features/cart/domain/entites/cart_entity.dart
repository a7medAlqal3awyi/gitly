import 'package:equatable/equatable.dart';

class CartEntity extends Equatable {
  final String? id;
  final List<ItemCart> ?items;
  final OrderSummary ?orderSummary;

  CartEntity({
    required this.id,
    required this.items,
    required this.orderSummary,
  });

  @override
  List<Object?> get props => [id, items, orderSummary];
}

class ItemCart extends Equatable {
  final String ?id;
  final int? productId;
  final String ?productName;
  final String ?imageUrl;
  final dynamic ?price;
  final dynamic ?priceAfterSale;
  final String ?type;
  final String? color;
  final String? size;
  final String? text;
  final String ? date;
  final List<String>? photos;
  final String? filePdf;
  final int ?quantity;
  final int ?maxData;
  final int ?minData;
  final dynamic ?totalPrice;

  ItemCart({
    required this.id,
    required this.productId,
    required this.productName,
    required this.imageUrl,
    required this.price,
    required this.priceAfterSale,
    required this.type,
    required this.color,
    required this.size,
    required this.text,
    required this.date,
    required this.photos,
    required this.filePdf,
    required this.quantity,
    required this.maxData,
    required this.minData,
    required this.totalPrice,
  });

  @override
  List<Object?> get props =>
      [
        id,
        productId,
        productName,
        imageUrl,
        price,
        priceAfterSale,
        type,
        color,
        size,
        text,
        date,
        photos,
        filePdf,
        quantity,
        maxData,
        minData,
        totalPrice,
      ];
}

class OrderSummary extends Equatable {
  final int ? totalItems;
  final dynamic ?totalPriceBeforeDiscount;
  final dynamic ? shippingPrice;
  final dynamic ? totalPriceAfterDiscount;
  final dynamic ?finalTotal;


  OrderSummary({
    required this.totalItems,
    required this.totalPriceBeforeDiscount,
    required this.shippingPrice,
    required this.totalPriceAfterDiscount,
    required this.finalTotal,
  });

  @override
  List<Object?> get props =>
      [
        totalItems,
        totalPriceBeforeDiscount,
        shippingPrice,
        totalPriceAfterDiscount,
        finalTotal,
      ];
}
