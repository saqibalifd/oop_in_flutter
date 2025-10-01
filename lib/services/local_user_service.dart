//Step 4: Polymorphism (Local Service)

import 'package:oopinflutter/model/user_model.dart';

import 'api_service.dart';

class LocalUserService implements ApiService {
  List<User> _localUsers = [
    User(
      1,
      "saqib@test.com",
      "Saqib",
      "Ali",
      "https://i.pravatar.cc/150?img=1",
    ),
    User(2, "ali@test.com", "Ali", "Khan", "https://i.pravatar.cc/150?img=2"),
  ];

  @override
  Future<List<User>> fetchUsers() async {
    return _localUsers;
  }
}
