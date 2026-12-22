abstract final class AdminItemStrings {
  static const _separator = ' · ';
  static const _from = 'من';

  static const title = 'الأصناف والخدمات';
  static const subtitle = 'اللي بيظهر للعميل في الرئيسية';
  static const newItem = 'صنف جديد';
  static const newService = 'خدمة جديدة';
  static const editService = 'تعديل الخدمة';
  static const addService = '+ إضافة خدمة للصنف ده';
  static const hiddenService = 'رقم 0 · مخفية';
  static const noServices = 'مفيش خدمات';
  static const emptyTitle = 'مفيش أصناف لسه';
  static const emptyMessage = 'ضيف أول صنف من زرار +';

  static const pickTitle = 'إضافة صنف';
  static const pickSubtitle = 'اختار الصنف، وبعدها ضيف خدماته وأسعارها';
  static const pickAction = 'اختار صنف';
  static const searchHint = 'ابحث عن صنف…';
  static const exists = 'موجود';
  static const serviceName = 'اسم الخدمة';
  static const price = 'السعر بالجنيه';
  static const days = 'مدة التنفيذ بالأيام';
  static const dynamicPrice = 'سعر متغير';
  static const save = 'حفظ';
  static const cancel = 'إلغاء';
  static const delete = 'حذف';
  static const deleteItem = 'حذف الصنف';
  static const deleteNote = 'الصنف وخدماته هيختفوا من عند العميل';

  static const requiredName = 'اكتب الاسم';
  static const invalidPrice = 'اكتب سعر أكبر من صفر';
  static const invalidDays = 'اكتب عدد أيام صحيح من 1 لـ 365';

  static String services(int count) => switch (count) {
    0 => noServices,
    >= 3 && <= 10 => '$count خدمات',
    _ => '$count خدمة',
  };

  static String summary(int count, String? minPrice) => [
    services(count),
    if (minPrice != null) count == 1 ? minPrice : '$_from $minPrice',
  ].join(_separator);

  static String addItem(String name) => 'إضافة $name';

  static String deleteQuestion(String name) => 'تحذف $name؟';

  static String editTitle(String service) => '$editService$_separator$service';

  static String newServiceTitle(String item) => '$newService$_separator$item';
}
