//Step 1: Model (Encapsulation)
class User {
  int _id;
  String _email;
  String _firstName;
  String _lastName;
  String _avatar;

  User(this._id, this._email, this._firstName, this._lastName, this._avatar);

  // Getters (Encapsulation)
  int get id => _id;
  String get email => _email;
  String get firstName => _firstName;
  String get lastName => _lastName;
  String get avatar => _avatar;

  // Factory Constructor (API se JSON → Object)
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      json['id'],
      json['email'],
      json['first_name'],
      json['last_name'],
      json['avatar'],
    );
  }
}
