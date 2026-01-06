import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_firebase/bloc/auth_bloc.dart';
import 'package:login_firebase/dark_light_mood/app_them.dart';
import 'package:login_firebase/dark_light_mood/them_bloc.dart';
import 'package:login_firebase/dark_light_mood/them_state.dart';
import 'package:login_firebase/repository/auth_repository.dart';
import 'package:login_firebase/ui/login_screen.dart';
import 'package:login_firebase/ui/modern_home.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthBloc(AuthRepository())),
        BlocProvider(create: (context) => ThemeBloc()),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Login Firebase',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            home: const SignupScreen(),
          );
        },
      ),
    );
  }
}
