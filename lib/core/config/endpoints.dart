abstract final class Endpoints {
  static const login = '/api/Auth/Login';
  static const register = '/api/Auth/registered';
  static const userItems = '/api/User/Items/GetAll';
  static const myAddresses = '/api/User/Addresses/GetMyAddresses';
  static const createAddress = '/api/User/Addresses/Create';
  static const createOrder = '/api/User/Orders/Create';
  static const myOrders = '/api/User/Orders/GetMyOrders';
  static const adminCreateItem = '/api/Admin/Items/Create';
  static const adminCreateService = '/api/Admin/Items/CreateService';
  static const adminUpdateService = '/api/Admin/Items/UpdateService';
  static const adminCreateCoupon = '/api/Admin/Coupons/Create';
  static const adminOrderStatuses = '/api/Admin/Orders/GetAllStatuses';
  static const adminItemStatuses = '/api/Admin/Orders/GetAllItemStatuses';
  static const adminOrders = '/api/Admin/Orders/GetAll';
  static const adminUpdateOrderStatus = '/api/Admin/Orders/UpdateStatus';
  static const adminUpdateItemStatus = '/api/Admin/Orders/UpdateItemStatus';
  static const adminCreateOfflineOrder = '/api/Admin/Orders/CreateOfflineOrder';
  static const adminPersons = '/api/Admin/Persons/GetAll';

  static String orderDetails(int orderId) =>
      '/api/User/Orders/GetDetails/$orderId';

  static String adminDeleteItem(int itemId) =>
      '/api/Admin/Items/Delete/$itemId';

  static String adminOrderDetails(int orderId) =>
      '/api/Admin/Orders/GetDetails/$orderId';

  static String adminPerson(int personId) =>
      '/api/Admin/Persons/GetById/$personId';
}
