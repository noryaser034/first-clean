abstract final class CatalogStrings {
  static const _greeting = 'أهلاً';
  static const _guest = 'بيك';
  static const _from = 'من';
  static const _readyWithin = 'جاهز خلال';

  static const question = 'إيه اللي محتاج يتغسل النهارده؟';
  static const searchHint = 'ابحث عن صنف…';
  static const promoTitle = 'خصم ١٠٪ على طلبك';
  static const promoMessage = 'اكتب الكوبون وانت بتأكد الطلب';
  static const promoCode = 'SAVE10';
  static const showAll = 'عرض الكل';

  static const serviceQuestion = 'اختار الخدمة';
  static const serviceHint = 'السعر ومدة التنفيذ حسب الخدمة';
  static const quantity = 'الكمية';
  static const addToCart = 'أضف للسلة';
  static const addedToCart = 'اتضاف للسلة';

  static const dynamicPrice = 'السعر يحدده المغسلة بعد الاستلام';
  static const dynamicPriceShort = 'السعر بعد الاستلام';
  static const unavailable = 'مش متاح حالياً';
  static const noItemsTitle = 'مفيش أصناف دلوقتي';
  static const noItemsMessage = 'الأصناف هتظهر هنا أول ما تتضاف';
  static const noMatchTitle = 'مفيش نتيجة';
  static const noMatchMessage = 'جرّب تكتب اسم صنف تاني';
  static const noServicesTitle = 'مفيش خدمات متاحة';
  static const noServicesMessage = 'جرّب صنف تاني أو ارجع بعد شوية';
  static const missingItemTitle = 'الصنف مش موجود';
  static const missingItemMessage = 'ارجع للرئيسية واختار صنف تاني';

  static String greeting(String? firstName) =>
      '$_greeting ${firstName ?? _guest}';

  static String from(String price) => '$_from $price';

  static String readyWithin(String days) => '$_readyWithin $days';
}
