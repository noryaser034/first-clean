abstract final class Routes {
  static const root = '/';
  static const adminRoot = '/admin';
  static const splash = '/splash';
  static const login = '/login';
  static const register = '/register';
  static const kit = '/kit';

  static const home = '/home';
  static const orders = '/orders';
  static const cart = '/cart';
  static const profile = '/profile';
  static const cartNewAddress = '$cart/$cartNewAddressPath';
  static const profileDetails = '$profile/$profileDetailsPath';
  static const profileAddresses = '$profile/$profileAddressesPath';
  static const profileNewAddress = '$profileAddresses/$profileNewAddressPath';

  static const adminOrders = '/admin/orders';
  static const adminOfflineOrder = '$adminOrders/$offlineOrderPath';
  static const adminItems = '/admin/items';
  static const adminCoupons = '/admin/coupons';
  static const adminUsers = '/admin/users';
  static const adminProfile = '/admin/profile';
  static const adminProfileDetails = '$adminProfile/$profileDetailsPath';

  static const orderIdParam = 'orderId';
  static const itemIdParam = 'itemId';
  static const personIdParam = 'personId';

  static const itemPath = 'item/:$itemIdParam';
  static const orderPath = ':$orderIdParam';
  static const personPath = ':$personIdParam';
  static const cartNewAddressPath = 'address/new';
  static const profileDetailsPath = 'details';
  static const profileAddressesPath = 'addresses';
  static const profileNewAddressPath = 'new';
  static const offlineOrderPath = 'offline';
  static const orderSuccessPath = '/order-success/:$orderIdParam';

  static String item(int itemId) => '$home/item/$itemId';
  static String order(int orderId) => '$orders/$orderId';
  static String orderSuccess(int orderId) => '/order-success/$orderId';
  static String adminOrder(int orderId) => '$adminOrders/$orderId';
  static String adminUser(int personId) => '$adminUsers/$personId';
}
