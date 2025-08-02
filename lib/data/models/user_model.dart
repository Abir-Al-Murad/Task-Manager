class User_Model {
  late String id;
  late String email;
  late String firstName;
  late String lastName;
  late String mobile;
  String? photo;

  String get fullName {
    return '$firstName $lastName';
  }

  User_Model({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.mobile,
    this.photo,
  }
  );

  User_Model.fromJson(Map<String, dynamic> jsonData) {
    //(named Constructor)data convertion er role play korbe...json data k class er ek ekta variable insert korbe
    id = jsonData['_id'];
    email = jsonData['email'];
    firstName = jsonData['firstName'];
    lastName = jsonData['lastName'];
    mobile = jsonData['mobile'];
    photo = jsonData['photo'];
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'mobile': mobile,
      'photo': photo,
    };
  }
}
