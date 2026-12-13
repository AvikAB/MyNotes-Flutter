import 'package:material_ui/material_ui.dart';
import 'package:notes_with_firebase/providers/notes_provider.dart';
import 'package:provider/provider.dart';

class AddNoteScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  TextEditingController titleCon = TextEditingController();
  TextEditingController descCon = TextEditingController();
  GlobalKey<FormState> gkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Notes'),
      ),

      body: Form(
        key: gkey,
        child: ListView(
          padding: EdgeInsets.all(15),
          children: [
            TextFormField(
              controller: titleCon,
              decoration: InputDecoration(
                hintText: 'Title',
                border: OutlineInputBorder(),
              ),
              validator: (val){
                if(val==null || val.isEmpty){
                  return 'Please Enter Title';
                }
                return null;
              },
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: descCon,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Description',
                border: OutlineInputBorder(),
              ),
              validator: (val){
                if(val==null || val.isEmpty){
                  return 'Please Enter Description';
                }
                return null;
              },
            ),
            SizedBox(height: 30),
            Consumer<NotesProvider>(     // uses Consumer for adding note 
              builder: (context, provider, child) {
                return provider.loading ? Center(child: CircularProgressIndicator()):
                ElevatedButton(
                  onPressed: (){
                    if(gkey.currentState!.validate()) {
                      provider.addNote(titleCon.text, descCon.text);
                    }
                  }, 
                  child: Text('Save Note'),
                );
              }
            )
          ]
        ),
      )
    );
  }
}