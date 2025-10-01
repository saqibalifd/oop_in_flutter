//🟢 Step 2: Abstraction
import 'package:oopinflutter/model/user_model.dart';

abstract class ApiService {
  Future<List<User>> fetchUsers();
}
