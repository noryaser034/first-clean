import 'package:first_clean/features/addresses/domain/entities/address.dart';

abstract final class AdminUserStrings {
  static const _account = 'رقم الحساب';
  static const _addresses = 'العناوين';
  static const _separator = ' · ';

  static const subtitle = 'كل الحسابات المسجلة على الأبلكيشن';
  static const searchHint = 'ابحث بالاسم أو الموبايل…';
  static const all = 'الكل';
  static const customers = 'عملاء';
  static const admins = 'أدمن';
  static const emptyTitle = 'مفيش مستخدمين لسه';
  static const emptyMessage = 'الحسابات الجديدة هتظهر هنا';
  static const noMatchTitle = 'مفيش نتيجة';
  static const noMatchMessage = 'جرّب اسم أو رقم تاني';
  static const contact = 'بيانات التواصل';
  static const noContact = 'مفيش بيانات تواصل';
  static const noAddresses = 'مفيش عناوين مسجلة';

  static String account(int personId) => '$_account $personId';

  static String addresses(int count) => '$_addresses ($count)';

  static String addressContact(Address address) => [
    if (address.landmark.isNotEmpty) address.landmark,
    if (address.phoneNumber.isNotEmpty) address.phoneNumber,
  ].join(_separator);
}
