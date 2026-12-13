class NoteModel {
  String id, userId, title, desc;
  DateTime createdAt;

  NoteModel(this.id, this.userId, this.title, this.desc, this.createdAt);

  factory NoteModel.fromMap(Map<String, dynamic> map) => NoteModel (
    map['id'],
    map['user_id'],
    map['title'],
    map['desc'],
    DateTime.parse(map['created_at'])    // its diff datatype, DateTime, thats why its parse here
  );

  Map<String, dynamic> toMap() => {
    'id' : id,
    'user_id' : userId,
    'title' : title,
    'desc' : desc,
    'created_at' : createdAt.toString(),
  };

  /*
  the fromMap() function acts as a translator that converts data from a format stored
  in the database (a Map) back into an easy-to-use Object in your Flutter app.
  */
}