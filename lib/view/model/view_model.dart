class UserModel{
  String id;
  String firstName;
  String lastname;
  String email;
  String? contact;

  UserModel({
    required this.id,
    required this.firstName,
    required this.lastname,
    required this.email,
    this.contact,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': this.id,
      'firstName': this.firstName,
      'lastname': this.lastname,
      'email': this.email,
      'contact': this.contact,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as String,
      firstName: map['firstName'] as String,
      lastname: map['lastname'] as String,
      email: map['email'] as String,
      contact: map['contact'] as String,
    );
  }}