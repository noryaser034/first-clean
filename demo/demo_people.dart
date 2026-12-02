abstract final class DemoPeople {
  static const customerPhone = '01012345678';
  static const adminPhone = '01099887766';

  static final persons = [
    _person(21, 'محمد', 'علي', customerPhone, 'User'),
    _person(22, 'سارة', 'حسن', '01155554444', 'User'),
    _person(23, 'أحمد', 'مصطفى', '01223334455', 'User'),
    _person(24, 'منى', 'السيد', '01011112222', 'User'),
    _person(25, 'يوسف', 'إبراهيم', '01566778899', 'User'),
    _person(26, 'كريم', 'عادل', adminPhone, 'Admin'),
  ];

  static final customerAddresses = [
    _address(31, 'شارع التحرير', 'الدقي', '12', '4', 'جنب محطة مترو الدقي'),
    _address(
      32,
      'شارع مصطفى النحاس',
      'مدينة نصر',
      '45',
      '9',
      'قدام سيتي ستارز',
    ),
  ];

  static final _addressesById = {
    21: customerAddresses,
    22: [_address(33, 'شارع 9', 'المعادي', '7', '2', 'جنب مسجد الفاروق')],
    23: [_address(34, 'شارع جامعة الدول', 'المهندسين', '18', '6', null)],
  };

  static Map<String, Object?> byPhone(String phone) {
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    final tail = digits.length > 10
        ? digits.substring(digits.length - 10)
        : digits;
    return persons.firstWhere(
      (person) => '${person['phoneNumber']}'.endsWith(tail),
      orElse: () => persons.first,
    );
  }

  static Map<String, Object?> details(int personId) => {
    ...persons.firstWhere(
      (person) => person['personID'] == personId,
      orElse: () => persons.first,
    ),
    'addresses': _addressesById[personId] ?? const <Object>[],
  };

  static Map<String, Object?> _person(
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

  static Map<String, Object?> _address(
    int id,
    String street,
    String area,
    String building,
    String apartment,
    String? landmark,
  ) => {
    'addressID': id,
    'phoneNumber': customerPhone,
    'streetName': street,
    'area': area,
    'buildingNumber': building,
    'apartmentNumber': apartment,
    'landmark': landmark,
  };
}
