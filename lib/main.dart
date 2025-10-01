import 'package:flutter/material.dart';
import 'package:oopinflutter/services/usr_api_service.dart';
import 'package:oopinflutter/view/user_view.dart';
import 'package:oopinflutter/viewmodel/usr_view_model.dart';
import 'package:provider/provider.dart';

// import 'services/local_user_service.dart'; // Local data ke liye

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => UserViewModel(UserApiService()), // API Service
          // create: (_) => UserViewModel(LocalUserService()), // Local Service
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const UserScreen(),
    );
  }
}
