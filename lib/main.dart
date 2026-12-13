import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notes_with_firebase/firebase_options.dart';
import 'package:notes_with_firebase/providers/my_auth_provider.dart';
import 'package:notes_with_firebase/providers/notes_provider.dart';
import 'package:notes_with_firebase/utils/route_helper.dart';
import 'package:provider/provider.dart';

final scaffoldMessengerkey = GlobalKey<ScaffoldMessengerState>();
final navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const new({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => MyAuthProvider(), lazy: false),  // lazy for the provider take decisions to shown the next screen
        ChangeNotifierProvider(create: (context) => NotesProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
              padding: EdgeInsets.all(15),
            )
          )
        ),
        routes: RouteHelper.routes(),
        onGenerateRoute: (settings) => RouteHelper.onGenerateRoutes(settings),
        scaffoldMessengerKey: scaffoldMessengerkey,
        navigatorKey: navigatorKey,
      )
    );
  }
}