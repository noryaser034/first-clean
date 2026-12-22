Map<String, Object?> orderJson(
  int id,
  double total,
  int statusId,
  String status, {
  int? person,
  int? customer,
}) => {
  'orderID': id,
  'personID': person,
  'customerID': customer,
  'totalAmount': total,
  'statusID': statusId,
  'statusName': status,
};

List<Map<String, Object>> statusesJson(List<String> names, {int first = 1}) => [
  for (final (index, name) in names.indexed)
    {'statusID': index + first, 'statusName': name},
];

Map<String, Object?> orderItemJson(
  int id,
  String item,
  String service,
  int quantity,
  double price,
  String date,
  String status,
) => {
  'orderItemID': id,
  'itemID': 1,
  'itemName': item,
  'itemServiceID': id,
  'serviceName': service,
  'quantity': quantity,
  'unitPrice': price,
  'subTotal': price * quantity,
  'durationDays': 2,
  'expectedDeliveryDate': date,
  'statusID': 2,
  'statusName': status,
};

Map<String, Object?> personJson(
  int id,
  String first,
  String last,
  String phone,
  String role,
) => {
  'personID': id,
  'firstName': first,
  'lastName': last,
  'email': '$phone@firstclean.invalid',
  'role': role,
  'phoneNumber': phone,
};

Map<String, Object?> orderDetailsJson(int id, {int? person, int? customer}) => {
  'orderID': id,
  'personID': person,
  'customerID': customer,
  'subTotal': 65,
  'discountAmount': 6.5,
  'totalAmount': 58.5,
  'statusID': 2,
  'statusName': 'تم الاستلام بواسطة المغسلة',
  'items': [
    orderItemJson(
      201,
      'قميص',
      'غسيل وكوي',
      2,
      25,
      '2026-11-30T12:00:00',
      'قيد الغسيل',
    ),
    orderItemJson(
      202,
      'بنطلون',
      'كوي فقط',
      1,
      15,
      '2026-11-29T12:00:00',
      'تم الانتهاء',
    ),
  ],
};
