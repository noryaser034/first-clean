abstract final class CartStrings {
  static const _currencySeparator = '×';

  static const pieces = 'القطع';
  static const addItem = '+ أضف صنف';
  static const deliveryAddress = 'عنوان التوصيل';
  static const newAddress = '+ عنوان جديد';
  static const coupon = 'كوبون الخصم (اختياري)';
  static const couponHint = 'اكتب الكوبون';
  static const applyCoupon = 'تطبيق';
  static const couponApplied = 'اتطبّق';
  static const couponRejected = 'مش صالح';
  static const cancelCoupon = 'إلغاء';
  static const discountPending = 'يتحسب عند التأكيد';
  static const pendingPrices = 'فيه بنود سعرها هيتحدد لاحقاً';
  static const agreeDynamic = 'أوافق إن سعر بعض الأصناف يتحدد بعد المعاينة';
  static const confirm = 'تأكيد الطلب';
  static const chooseAddress = 'اختار عنوان التوصيل الأول';

  static const emptyTitle = 'السلة فاضية';
  static const emptyMessage = 'ضيف الأصناف اللي محتاج تغسلها';
  static const browse = 'تصفّح الأصناف';

  static const addressNotFound = 'العنوان مش موجود، اختار عنوان تاني';
  static const unavailableItems = 'فيه صنف أو أكتر مش متاح دلوقتي';
  static const invalidCoupon = 'الكوبون غلط أو منتهي';
  static const invalidItem = 'فيه صنف مش صحيح في السلة';
  static const uncertainOrder =
      'السيرفر اتأخر في الرد، راجع طلباتي قبل ما تأكد تاني';

  static String lineDetails(String service, int quantity, String price) =>
      '$service · $quantity $_currencySeparator $price';
}
