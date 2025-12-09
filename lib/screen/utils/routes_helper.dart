import 'package:flutter/material.dart';
import 'package:note_app/screen/auth/login_screen.dart';
import 'package:note_app/screen/auth/register_screen.dart';
import 'package:note_app/screen/auth/reset_password.dart';
import 'package:note_app/screen/home/home_screen.dart';
import 'package:note_app/screen/notes/add_notes/add_notes.dart';
import 'package:note_app/screen/notes/update_note/update_note_screen.dart';
import 'package:note_app/screen/splash_screen/splash_screen.dart';

class RoutesHelper {
  static String initial = '/';
  static String login = '/login';
  static String register = '/register';
  static String forgotPassword = '/forgotPassword';
  static String home = '/home';
  static String addNote = '/addNote';
  static const String updateNote = '/updateNote';

  static Map<String, WidgetBuilder> routes() => {
    initial: (context) => SplashScreen(),
    login: (context) => LoginScreen(),
    register: (context) => RegisterScreen(),
    forgotPassword: (context) => ResetPasswordScreen(),
    home: (context) => HomeScreen(),
    addNote: (context) => AddNotesScreen(),
  };

  static onGenerateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case updateNote:
        {
          final args = settings.arguments;
          return MaterialPageRoute(builder: (context) => UpdateNoteScreen());
        }
      default:
        return null;
    }
  }
}
