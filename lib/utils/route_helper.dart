import 'package:material_ui/material_ui.dart';
import 'package:notes_with_firebase/models/note_model.dart';
import 'package:notes_with_firebase/screens/add_note_screen.dart';
import 'package:notes_with_firebase/screens/forgot_password_screen.dart';
import 'package:notes_with_firebase/screens/home_screen.dart';
import 'package:notes_with_firebase/screens/login_screen.dart';
import 'package:notes_with_firebase/screens/register_screen.dart';
import 'package:notes_with_firebase/screens/splash_screen.dart';
import 'package:notes_with_firebase/screens/update_note_screen.dart';

class RouteHelper {
  static String initial = '/';
  static String login = '/login';
  static String register = '/register';
  static String home = '/home';
  static String forgotPassword = '/forgotPassword';
  static String newNote = '/newNote';
  static const String updateNote = '/updateNote';

  static Map<String, WidgetBuilder> routes() => {
    initial: (_) => SplashScreen(),
    login: (_) => LoginScreen(),
    register: (_) => RegisterScreen(),
    forgotPassword: (_) => ForgotPasswordScreen(),
    home: (_) => HomeScreen(),
    newNote: (_) => AddNoteScreen(),
  };

  static onGenerateRoutes(RouteSettings settings){
    switch(settings.name){
      case updateNote: {
        //final args = settings.arguments;
        // this changes when updateNote() func was written, from args to note for deliver the note in the update logic phase
        NoteModel note = settings.arguments as NoteModel;
        return MaterialPageRoute(
          builder: (_) => UpdateNoteScreen(note: note),
        );
      }
    }
  }
}