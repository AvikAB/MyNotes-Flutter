class UserModel {
  late String id, name, email;
  late DateTime createdAt;

  UserModel(this.id, this.name, this.email, this.createdAt);   // constructor

  // dart object will converted to map:
  Map<String, dynamic> toMap() => {
    'id' : id,
    'name' : name,
    'email' : email,
    'created_at' : createdAt,
  };
}