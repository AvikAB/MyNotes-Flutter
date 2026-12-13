import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notes_with_firebase/main.dart';
import 'package:notes_with_firebase/models/note_model.dart';
import 'package:notes_with_firebase/utils/show_messages.dart';

class NotesProvider with ChangeNotifier{
  List<NoteModel> notes = [];
  bool loading = false;
  FirebaseFirestore db = FirebaseFirestore.instance;
  FirebaseAuth auth = FirebaseAuth.instance;   // auth here for uses user's ID for notes

  void getNote() async {   // getNote() func will call before the HomeScreen()
    notes.clear();
    _loading(true);
    try {
      final result = await db.collection('notes').where('user_id', isEqualTo: auth.currentUser!.uid).get();     // it will save all notes of user here
      for(var doc in result.docs){
        NoteModel note = NoteModel.fromMap(doc.data());   // fromMap() func
        notes.add(note);
      }
      notifyListeners();
    } on FirebaseException catch(e){
      showMsg(e.message);
    } catch(e){
      showMsg(e.toString());
    } finally {
      _loading(false);
    }
  }

  void addNote(String title, String desc) async {
    _loading(true);
    String id = DateTime.now().millisecondsSinceEpoch.toString();
    try {
      NoteModel note = NoteModel(id, auth.currentUser!.uid, title, desc, DateTime.now());
      await db.collection('notes').doc(id).set(note.toMap());   
      // in the collection path 'notes' of the firestore, in the id documents set the note as dart type gives wrong so need to convert into map for access data in note_model.dart 
      getNote();   // update the homescreen with the new notes
      Navigator.pop(navigatorKey.currentContext!);
    } on FirebaseException catch(e){
      showMsg(e.message);
    } catch(e){
      showMsg(e.toString());
    } finally {
      _loading(false);
    }
  }

  void updateNote(String title, String desc, String noteID) async {
    _loading(true);
    try {
      await db.collection('notes').doc(noteID).update({
        'title' : title,
        'desc' : desc,
      });
      getNote();   // update the hoemScreen
      Navigator.pop(navigatorKey.currentContext!);
    } on FirebaseException catch(e){
      showMsg(e.message);
    } catch(e){
      showMsg(e.toString());
    } finally {
      _loading(false);
    }
  }

  void deleteNote(NoteModel note) async {
    _loading(true);
    try {
      await db.collection('notes').doc(note.id).delete();   // from 'notes' collection delete the doc of note.id
      getNote();  // update the homescreen
    } on FirebaseException catch(e){
      showMsg(e.message);
    } catch(e){
      showMsg(e.toString());
    } finally {
      _loading(false);
    }
  }

  _loading(bool val){
    loading = val;
    notifyListeners();
  }
}