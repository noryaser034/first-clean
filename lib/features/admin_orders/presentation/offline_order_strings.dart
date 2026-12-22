import 'package:first_clean/core/config/app_strings.dart';

abstract final class OfflineOrderStrings {
  static const _separator = ' · ';

  static const customer = 'بيانات العميل';
  static const fullName = 'الاسم بالكامل *';
  static const phone = 'الموبايل (اختياري)';
  static const address = 'العنوان (اختياري)';
  static const item = 'الصنف';
  static const chooseItem = 'اختار الصنف';
  static const service = 'الخدمة';
  static const add = 'إضافة';
  static const totalNote = 'السيرفر هو اللي بيحسب الإجمالي النهائي';
  static const create = 'إنشاء الأوردر';

  static const requiredName = 'اكتب اسم العميل';
  static const requiredLines = 'ضيف صنف واحد على الأقل';
  static const noServicesTitle = 'مفيش خدمات متاحة';
  static const noServicesMessage = 'ضيف خدمات للأصناف الأول';
  static const unavailableItems = 'فيه صنف أو أكتر مش متاح دلوقتي';
  static const invalidItem = 'فيه صنف مش صحيح في الأوردر';
  static const uncertainOrder =
      'السيرفر اتأخر في الرد، راجع الطلبات قبل ما تعمل الأوردر تاني';

  static String price(String price, String days) => '$price$_separator$days';

  static String line(String service, int quantity) => '$service × $quantity';

  static String total(String pieces) => '${AppStrings.total}$_separator$pieces';
}
