// To parse this JSON data, do
//
//     final userSignin = userSigninFromJson(jsonString);

import 'dart:convert';

UserSignin userSigninFromJson(String str) => UserSignin.fromJson(json.decode(str));

String userSigninToJson(UserSignin data) => json.encode(data.toJson());

class UserSignin {
    String message;
    String accessToken;
    String refreshToken;
    User user;

    UserSignin({
        required this.message,
        required this.accessToken,
        required this.refreshToken,
        required this.user,
    });

    factory UserSignin.fromJson(Map<String, dynamic> json) => UserSignin(
        message: json["message"],
        accessToken: json["access_token"],
        refreshToken: json["refreshToken"],
        user: User.fromJson(json["user"]),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "access_token": accessToken,
        "refreshToken": refreshToken,
        "user": user.toJson(),
    };
}

class User {
    String id;
    String email;
    String displayName;
    String role;
    bool isVerified;
    DateTime createdAt;

    User({
        required this.id,
        required this.email,
        required this.displayName,
        required this.role,
        required this.isVerified,
        required this.createdAt,
    });

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        email: json["email"],
        displayName: json["displayName"],
        role: json["role"],
        isVerified: json["isVerified"],
        
        createdAt: DateTime.parse(json["createdAt"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "email": email,
        "displayName": displayName,
        "role": role,
        "isVerified": isVerified,
        "createdAt": createdAt.toIso8601String(),
    };
}
