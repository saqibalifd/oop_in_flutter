//Step 5: ViewModel (State Management with Provider)
import 'package:flutter/foundation.dart';
import 'package:oopinflutter/model/user_model.dart';
import '../services/api_service.dart';

class UserViewModel extends ChangeNotifier {
  final ApiService apiService;
  List<User> _users = [];
  bool _isLoading = false;

  UserViewModel(this.apiService);

  List<User> get users => _users;
  bool get isLoading => _isLoading;

  Future<void> fetchUsers() async {
    _isLoading = true;
    notifyListeners();

    _users = await apiService.fetchUsers();

    _isLoading = false;
    notifyListeners();
  }
}
