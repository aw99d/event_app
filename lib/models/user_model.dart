class UserModel {
  String id;
  String name;
  String email;
  List<String> favouriteIds;


  UserModel({required this.id , required this.name , required this.email  , required this.favouriteIds});


UserModel.fromJson(Map <String , dynamic> json) : this(
id: json['id'],
name: json['name'],
email: json['email'],
favouriteIds: (json['favouriteIds'] as List).cast<String>(),

);

 Map<String , dynamic> toJson()=>{
  'id':id,
  'name':name,
  'email':email,
  'favouriteIds':favouriteIds,

 };
}