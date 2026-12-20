class AppUser {
  String name;
  String phone;
  String password;

  AppUser({required this.name, required this.phone, required this.password});
}

final List<AppUser> appUsers = [
  AppUser(name: 'yazn', phone: '0912345678', password: '1234'),
  AppUser(name: 'obai', phone: '0987654321', password: '4321'),
];
AppUser? currentUser;
