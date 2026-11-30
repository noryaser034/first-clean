abstract final class OrderStrings {
  static const _nearestDelivery = 'أقرب تسليم متوقع:';

  static const successHint = 'تقدر تتابع حالة كل صنف من طلباتي';
  static const orderNumber = 'رقم الطلب';
  static const discount = 'الخصم';
  static const trackOrder = 'تابع طلبك';
  static const backHome = 'الرجوع للرئيسية';

  static String number(int orderId) => '#$orderId';

  static String nearestDelivery(String date) => '$_nearestDelivery $date';
}
