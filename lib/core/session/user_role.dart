enum UserRole {
  user('User'),
  admin('Admin'),
  superAdmin('SuperAdmin');

  const UserRole(this.apiName);

  final String apiName;

  bool get isAdmin => this != UserRole.user;

  static UserRole? fromApi(String? name) =>
      values.where((role) => role.apiName == name).firstOrNull;
}
