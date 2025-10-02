import 'dart:convert';

class LoginResponseModel {
    String? status;
    String? message;
    Data? data;

    LoginResponseModel({
        this.status,
        this.message,
        this.data,
    });

    factory LoginResponseModel.fromJson(String str) => LoginResponseModel.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory LoginResponseModel.fromMap(Map<String, dynamic> json) => LoginResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromMap(json["data"]),
    );

    Map<String, dynamic> toMap() => {
        "status": status,
        "message": message,
        "data": data?.toMap(),
    };
}

class Data {
    User? user;
    String? accessToken;

    Data({
        this.user,
        this.accessToken,
    });

    factory Data.fromJson(String str) => Data.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory Data.fromMap(Map<String, dynamic> json) => Data(
        user: json["user"] == null ? null : User.fromMap(json["user"]),
        accessToken: json["access_token"],
    );

    Map<String, dynamic> toMap() => {
        "user": user?.toMap(),
        "access_token": accessToken,
    };
}

class User {
    int? id;
    String? name;
    String? email;
    dynamic phone;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? isVendor;

    User({
        this.id,
        this.name,
        this.email,
        this.phone,
        this.createdAt,
        this.updatedAt,
        this.isVendor,
    });

    factory User.fromJson(String str) => User.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory User.fromMap(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        isVendor: json["is_vendor"],
    );

    Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
        "email": email,
        "phone": phone,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "is_vendor": isVendor,
    };
}
