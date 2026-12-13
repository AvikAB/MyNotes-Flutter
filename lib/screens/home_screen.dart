import 'package:material_ui/material_ui.dart';
import 'package:notes_with_firebase/providers/my_auth_provider.dart';
import 'package:notes_with_firebase/providers/notes_provider.dart';
import 'package:notes_with_firebase/utils/route_helper.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    Provider.of<NotesProvider>(context, listen: false).getNote();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: (){
              showDialog(context: context, builder: (context) => AlertDialog(
                title: Text('Logout'),
                content: Text('Are you sure you want to logout?'),
                actions: [
                  TextButton(
                    onPressed: (){
                      Navigator.pop(context);
                    }, 
                    child: Text('No'),
                  ),
                  TextButton(
                    onPressed: (){
                      Navigator.pop(context);
                      Provider.of<MyAuthProvider>(context, listen: false).logout();
                    }, 
                    child: Text('Yes'),
                  ),
                ],
              ));
            }, 
            child: Icon(Icons.logout_outlined),
          )
        ],
      ),

      body: Consumer<NotesProvider>(
        builder: (context, provider, child){
          return provider.loading ? Center(child: CircularProgressIndicator()):
            provider.notes.isEmpty ? Center(child: Text('No Notes Yet. Add One!', style: TextStyle(color: Colors.grey))):
          ListView(
            children: [
              for(var note in provider.notes)
                ListTile(
                  title: Text(note.title),
                  subtitle: Text(note.desc),
                  leading: Icon(Icons.menu_book_sharp),
                  trailing: IconButton(
                    onPressed: (){
                      provider.deleteNote(note);
                    }, 
                    icon: Icon(Icons.delete_sharp),
                  ),
                  onTap: (){
                    Navigator.pushNamed(context, RouteHelper.updateNote, arguments: note);  // pass the note
                  },
                )
            ],
          );
        }
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: (){
          Navigator.pushNamed(context, RouteHelper.newNote);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}