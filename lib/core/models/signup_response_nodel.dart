// // 📋 Signup Response Model
// import 'package:michaelcurranmc/core/models/user_model.dart';

// class SignupResponse {
//   final String message;      // 💬 Response message
//   final String accessToken;  // 🔑 JWT access token
//   final User user;          // 👤 User data
//   final bool isverified;

//   SignupResponse({
//     required this.isverified,
//     required this.message,
//     required this.accessToken,
//     required this.user,
//   });

//   // 📥 Create from JSON response
//   factory SignupResponse.fromJson(Map<String, dynamic> json) {
//     return SignupResponse(
//       isverified: json['isVerified'] ?? false,
//       message: json['message'] ?? '',
//       accessToken: json['access_token'] ?? '',
//       user: User.fromJson(json['user'] ?? {}),
//     );
//   }
// }