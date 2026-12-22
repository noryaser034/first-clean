import 'package:first_clean/features/addresses/domain/entities/address.dart';

abstract final class AdminOrderStrings {
  static const _ordersUnit = 'طلب';
  static const _pendingUnit = 'قيد الانتظار';
  static const _separator = ' · ';
  static const _building = 'عمارة';
  static const _delivery = 'تسليم';
  static const _offlineCustomer = 'عميل أوفلاين';
  static const _addressesCount = 'عناوين العميل:';

  static const all = 'الكل';
  static const newOffline = 'أوردر أوفلاين';
  static const search = 'بحث';
  static const closeSearch = 'إغلاق البحث';
  static const searchHint = 'اكتب رقم الطلب';
  static const emptyTitle = 'مفيش طلبات لسه';
  static const emptyMessage = 'الطلبات الجديدة هتظهر هنا';
  static const noMatchTitle = 'مفيش نتيجة';
  static const noMatchMessage = 'غيّر الفلاتر أو رقم الطلب';

  static const orderStatus = 'حالة الطلب ككل';
  static const itemsNote = 'كل صنف حالته واحدة';
  static const updatePrice = 'تحديث السعر';
  static const priceTitle = 'سعر الصنف';
  static const priceLabel = 'السعر النهائي للصنف بالجنيه';
  static const priceNote = 'ده إجمالي سعر الصنف كله، مش سعر القطعة';
  static const invalidPrice = 'اكتب سعر أكبر من صفر';
  static const savePrice = 'حفظ السعر';
  static const customerLoading = 'بنجيب بيانات العميل…';
  static const customerFailed = 'بيانات العميل مش متاحة، اضغط للمحاولة';

  static String counts(int orders, int pending) =>
      '$orders $_ordersUnit$_separator$pending $_pendingUnit';

  static String offlineCustomer(int? customerId) =>
      customerId == null ? _offlineCustomer : '$_offlineCustomer #$customerId';

  static String address(Address address) => [
    address.area,
    address.streetName,
    '$_building ${address.buildingNumber}',
  ].join(_separator);

  static String addressesCount(int count) => '$_addressesCount $count';

  static String itemDetails(String price, String? deliveryDay) => [
    price,
    if (deliveryDay != null) '$_delivery $deliveryDay',
  ].join(_separator);
}
