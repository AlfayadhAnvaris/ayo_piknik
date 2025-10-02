class LoginRequestModel {
  String email;
  String password;

  //constructor, adalah fungsi khusus untuk menginisialisasi objek dari sebuah class, simpelnya seperti parameter di function tapi ada di class
  LoginRequestModel({required this.email, required this.password});

  // bentuk data awal adalah object
  // canvert ke map
  //convert ke json
  Map<String, dynamic> toMap() {
    return {'email': email, 'password': password};
  }
}
