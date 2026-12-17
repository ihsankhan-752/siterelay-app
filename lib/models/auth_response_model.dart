class AuthResponseModel {
  final String userId;
  final String token;

  const AuthResponseModel({required this.token, required this.userId});

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(token: json['token'], userId: json['userId']);
  }
}
