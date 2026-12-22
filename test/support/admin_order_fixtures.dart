import 'dart:async';

import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_details.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_item.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_tag.dart';
import 'package:first_clean/features/admin_orders/domain/repositories/admin_orders_repository.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/domain/entities/item_service.dart';
import 'package:first_clean/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:first_clean/features/orders/domain/entities/order_item.dart';
import 'package:first_clean/features/orders/domain/entities/order_receipt.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

const orderSheetDetails = AdminOrderDetails(
  receipt: OrderReceipt(
    orderID: 104,
    subTotal: 65,
    discountAmount: 0,
    totalAmount: 65,
  ),
  statusName: 'جاري الاستلام',
  items: [
    AdminOrderItem(
      item: OrderItem(
        orderItemID: 201,
        itemName: 'قميص',
        serviceName: 'كوي',
        quantity: 2,
        unitPrice: 10,
        subTotal: 20,
        statusName: 'جاري الاستلام',
      ),
    ),
    AdminOrderItem(
      item: OrderItem(
        orderItemID: 202,
        itemName: 'قميص',
        serviceName: 'غسيل',
        quantity: 1,
        unitPrice: 10,
        subTotal: 10,
        statusName: 'جاري الاستلام',
      ),
    ),
  ],
);

const carpetCatalog = [
  Item(
    itemID: 1,
    itemName: 'قميص',
    services: [
      ItemService(
        itemServiceID: 1,
        serviceName: 'كوي',
        price: 10,
        durationDays: 1,
      ),
      ItemService(
        itemServiceID: 2,
        serviceName: 'غسيل',
        price: 10,
        durationDays: 1,
        isDynamicPrice: true,
      ),
    ],
  ),
];

class FakeCatalog extends Fake implements CatalogRepository {
  Either<Failure, List<Item>> items = const Right(carpetCatalog);

  @override
  Future<Either<Failure, List<Item>>> getItems() async => items;
}

const readyStatus = OrderStatus(statusID: 3, statusName: 'جاري التسليم');

class FakeAdminOrders extends Fake implements AdminOrdersRepository {
  final orderReplies = <Completer<Either<Failure, Unit>>>[];
  final itemReplies = <int, Completer<Either<Failure, Unit>>>{};
  Completer<Either<Failure, AdminOrderDetails>>? details;
  Either<Failure, List<OrderStatus>> statuses = const Right([readyStatus]);

  @override
  Future<Either<Failure, AdminOrderDetails>> getDetails(int orderId) =>
      details?.future ?? Future.value(const Right(orderSheetDetails));

  @override
  Future<Either<Failure, List<OrderStatus>>> getStatuses() async => statuses;

  @override
  Future<Either<Failure, List<OrderStatus>>> getItemStatuses() async =>
      statuses;

  @override
  Future<Either<Failure, Unit>> updateStatus(int orderId, int statusId) {
    orderReplies.add(Completer());
    return orderReplies.last.future;
  }

  final priceReplies = <Completer<Either<Failure, Unit>>>[];
  final priceRequests = <(int, int, double)>[];

  @override
  Future<Either<Failure, Unit>> updateItemPrice(
    int orderId,
    int itemId,
    double newPrice,
  ) {
    priceRequests.add((orderId, itemId, newPrice));
    priceReplies.add(Completer());
    return priceReplies.last.future;
  }

  final availableTags = [
    const OrderTag(tagID: 1, tagCode: 'A1'),
    const OrderTag(tagID: 2, tagCode: 'B1'),
  ];
  Either<Failure, Unit> createTagReply = const Right(unit);
  Either<Failure, Unit> assignTagReply = const Right(unit);
  Failure? tagsFailure;
  Completer<void>? assignGate;
  final createdCodes = <String>[];
  final assignRequests = <(int, int)>[];

  @override
  Future<Either<Failure, List<OrderTag>>> getAvailableTags() async {
    final failure = tagsFailure;
    return failure == null ? Right([...availableTags]) : Left(failure);
  }

  @override
  Future<Either<Failure, Unit>> createTag(String tagCode) async {
    createdCodes.add(tagCode);
    if (createTagReply.isRight()) {
      availableTags.add(
        OrderTag(tagID: 10 + availableTags.length, tagCode: tagCode),
      );
    }
    return createTagReply;
  }

  @override
  Future<Either<Failure, Unit>> assignTag(int orderItemId, int tagId) async {
    assignRequests.add((orderItemId, tagId));
    await assignGate?.future;
    return assignTagReply;
  }

  @override
  Future<Either<Failure, Unit>> updateItemStatus(int itemId, int statusId) =>
      (itemReplies[itemId] = Completer()).future;
}
