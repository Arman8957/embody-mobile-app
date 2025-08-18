// class User {
//   final String id;
//   final String email;
//   final String displayName;
//   final String role;
//   final bool isVerified;
//   final String createdAt;

//   User({
//     required this.id,
//     required this.email,
//     required this.displayName,
//     required this.role,
//     required this.isVerified,
//     required this.createdAt,
//   });

//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: json['id'] ?? '',
//       email: json['email'],
//       displayName: json['displayName'],
//       role: json['role'],
//       isVerified: json['isVerified'],
//       createdAt: json['createdAt'],
//     );
//   }

// }


// To parse this JSON data, do
//
//     final user = userFromJson(jsonString);

import 'dart:convert';

User userFromJson(String str) => User.fromJson(json.decode(str));

String userToJson(User data) => json.encode(data.toJson());

class User {
    String message;
    String accessToken;
    UserClass user;

    User({
        required this.message,
        required this.accessToken,
        required this.user,
    });

    factory User.fromJson(Map<String, dynamic> json) => User(
        message: json["message"],
        accessToken: json["access_token"],
        user: UserClass.fromJson(json["user"]),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "access_token": accessToken,
        "user": user.toJson(),
    };
}

class UserClass {
    String id;
    String name;
    String email;
    String displayName;
    String role;
    bool isVerified;

    UserClass({
        required this.id,
        required this.name,
        required this.email,
        required this.displayName,
        required this.role,
        required this.isVerified,
    });

    factory UserClass.fromJson(Map<String, dynamic> json) => UserClass(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        displayName: json["displayName"],
        role: json["role"],
        isVerified: json["isVerified"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "displayName": displayName,
        "role": role,
        "isVerified": isVerified,
    };
}
