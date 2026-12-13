import 'package:material_ui/material_ui.dart';
import 'package:notes_with_firebase/models/note_model.dart';
import 'package:notes_with_firebase/providers/notes_provider.dart';
import 'package:provider/provider.dart';

class UpdateNoteScreen extends StatefulWidget {
  final NoteModel note;
  const new({super.key, required this.note});

  @override
  State<UpdateNoteScreen> createState() => _UpdateNoteScreenState();
}

// copy the add_note_screen's logic here:

class _UpdateNoteScreenState extends State<UpdateNoteScreen> {
  TextEditingController titleCon = TextEditingController();
  TextEditingController descCon = TextEditingController();
  GlobalKey<FormState> gkey = GlobalKey<FormState>();

  // in update screen, what will be present there from the initial state
  @override
  void initState() {
    titleCon.text = widget.note.title;
    descCon.text = widget.note.desc;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Update Notes'),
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
                      provider.updateNote(titleCon.text, descCon.text, widget.note.id);  // send titleCon, descCon & note id in the updateNote func
                    }
                  }, 
                  child: Text('Update Note'),
                );
              }
            )
          ]
        ),
      )
    );
  }
}