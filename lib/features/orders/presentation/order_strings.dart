abstract final class OrderStrings {
  static const _nearestDelivery = 'أقرب تسليم متوقع:';
  static const _order = 'طلب';
  static const _quantity = 'الكمية';
  static const _total = 'الإجمالي';
  static const _expectedDelivery = 'التسليم المتوقع';

  static const successHint = 'تقدر تتابع حالة كل صنف من طلباتي';
  static const orderNumber = 'رقم الطلب';
  static const discount = 'الخصم';
  static const trackOrder = 'تابع طلبك';
  static const backHome = 'الرجوع للرئيسية';

  static const ordersHint = 'اضغط على أي طلب علشان تشوف تفاصيله';
  static const emptyTitle = 'مفيش طلبات لسه';
  static const emptyMessage = 'أول ما تعمل طلب هتلاقيه هنا';
  static const orderStatus = 'حالة الطلب';
  static const awaitingPrice = 'في انتظار التسعير';
  static const missingOrder = 'الطلب مش موجود';

  static String number(int orderId) => '#$orderId';

  static String title(int orderId) => '$_order ${number(orderId)}';

  static String total(String amount) => '$_total $amount';

  static String itemTitle(String item, String service) => '$item · $service';

  static String itemPrice(int quantity, String unitPrice, String subTotal) =>
      '$quantity × $unitPrice = $subTotal';

  static String lumpPrice(int quantity, String subTotal) =>
      '$_quantity $quantity = $subTotal';

  static String expectedDelivery(String date) => '$_expectedDelivery $date';

  static String nearestDelivery(String date) => '$_nearestDelivery $date';
}
