//Step 3: Inheritance (API Service)

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:oopinflutter/model/user_model.dart';
import 'api_service.dart';

class UserApiService implements ApiService {
  final String baseUrl = "https://reqres.in/api/users?page=1";

  @override
  Future<List<User>> fetchUsers() async {
    final response = await http.get(
      Uri.parse(baseUrl),
      headers: {'x-api-key': 'reqres-free-v1'},
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List<dynamic> usersJson = data['data'];
      return usersJson.map((json) => User.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load users");
    }
  }
}
