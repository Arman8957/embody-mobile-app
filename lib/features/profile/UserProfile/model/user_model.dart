// To parse this JSON data, do
//
//     final userPostModel = userPostModelFromJson(jsonString);

import 'dart:convert';

UserPostModel userPostModelFromJson(String str) =>
    UserPostModel.fromJson(json.decode(str));

String userPostModelToJson(UserPostModel data) => json.encode(data.toJson());

class UserPostModel {
  final List<Post> posts;
  final NextCursor nextCursor;
  final bool hasNextPage;

  UserPostModel({
    required this.posts,
    required this.nextCursor,
    required this.hasNextPage,
  });

  factory UserPostModel.fromJson(Map<String, dynamic> json) => UserPostModel(
    posts: List<Post>.from(json["posts"].map((x) => Post.fromJson(x))),
    nextCursor: NextCursor.fromJson(json["nextCursor"]),
    hasNextPage: json["hasNextPage"],
  );

  Map<String, dynamic> toJson() => {
    "posts": List<dynamic>.from(posts.map((x) => x.toJson())),
    "nextCursor": nextCursor.toJson(),
    "hasNextPage": hasNextPage,
  };
}

class NextCursor {
  final String id;
  final DateTime createdAt;

  NextCursor({required this.id, required this.createdAt});

  factory NextCursor.fromJson(Map<String, dynamic> json) =>
      NextCursor(id: json["id"], createdAt: DateTime.parse(json["created_at"]));

  Map<String, dynamic> toJson() => {
    "id": id,
    "created_at": createdAt.toIso8601String(),
  };
}

class Post {
  final String id;
  final String userId;
  final String title;
  final String content;
  final String caption;
  final bool isPublic;
  final bool isFeatured;
  final String? imageUrl;
  final dynamic videoUrl;
  final int likeCount;
  final int commentCount;
  final DateTime createdAt;
  final String? workoutId;
  final DateTime updatedAt;
  final User user;
  final List<PostLike> postLikes;
  final List<Workout> workout;
  final bool liked;

  Post({
    required this.id,
    required this.userId,
    required this.title,
    required this.content,
    required this.caption,
    required this.isPublic,
    required this.isFeatured,
    required this.imageUrl,
    required this.videoUrl,
    required this.likeCount,
    required this.commentCount,
    required this.createdAt,
    required this.workoutId,
    required this.updatedAt,
    required this.user,
    required this.postLikes,
    required this.workout,
    required this.liked,
  });

  factory Post.fromJson(Map<String, dynamic> json) => Post(
    id: json["id"],
    userId: json["user_id"],
    title: json["title"],
    content: json["content"],
    caption: json["caption"],
    isPublic: json["is_public"],
    isFeatured: json["is_featured"],
    imageUrl: json["image_url"],
    videoUrl: json["video_url"],
    likeCount: json["like_count"],
    commentCount: json["comment_count"],
    createdAt: DateTime.parse(json["created_at"]),
    workoutId: json["workout_id"],
    updatedAt: DateTime.parse(json["updated_at"]),
    user: User.fromJson(json["user"]),
    postLikes: List<PostLike>.from(
      json["post_likes"].map((x) => PostLike.fromJson(x)),
    ),
    workout: List<Workout>.from(
      json["workout"].map((x) => Workout.fromJson(x)),
    ),
    liked: json["liked"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "title": title,
    "content": content,
    "caption": caption,
    "is_public": isPublic,
    "is_featured": isFeatured,
    "image_url": imageUrl,
    "video_url": videoUrl,
    "like_count": likeCount,
    "comment_count": commentCount,
    "created_at": createdAt.toIso8601String(),
    "workout_id": workoutId,
    "updated_at": updatedAt.toIso8601String(),
    "user": user.toJson(),
    "post_likes": List<dynamic>.from(postLikes.map((x) => x.toJson())),
    "workout": List<dynamic>.from(workout.map((x) => x.toJson())),
    "liked": liked,
  };
}

class PostLike {
  final String id;

  PostLike({required this.id});

  factory PostLike.fromJson(Map<String, dynamic> json) =>
      PostLike(id: json["id"]);

  Map<String, dynamic> toJson() => {"id": id};
}

class User {
  final String id;
  final String email;
  final String name;
  final String displayName;
  final String role;
  final String bio;
  final String userImageUrl;
  final String userImageBackurl;
  final bool isPremium;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? birthdate;
  final String? gender;
  final int? heightCm;
  final int? weightKg;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.displayName,
    required this.role,
    required this.bio,
    required this.userImageUrl,
    required this.userImageBackurl,
    required this.isPremium,
    required this.createdAt,
    required this.updatedAt,
    this.birthdate,
    this.gender,
    this.heightCm,
    this.weightKg,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      displayName: json['displayName'] ?? '',
      role: json['role'] ?? '',
      bio: json['bio'] ?? '',
      userImageUrl: json['userImageUrl'] ?? '',
      userImageBackurl: json['userImageBackurl'] ?? '',
      isPremium: json['is_premium'] ?? false,
      createdAt: DateTime.parse(
        json['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
      updatedAt: DateTime.parse(
        json['updatedAt'] ?? DateTime.now().toIso8601String(),
      ),
      birthdate: json['birthdate'] != null
          ? DateTime.parse(json['birthdate'])
          : null,
      gender: json['gender'],
      heightCm: json['height_cm'],
      weightKg: json['weight_kg'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'displayName': displayName,
      'role': role,
      'bio': bio,
      'userImageUrl': userImageUrl,
      'userImageBackurl': userImageBackurl,
      'is_premium': isPremium,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'birthdate': birthdate?.toIso8601String(),
      'gender': gender,
      'height_cm': heightCm,
      'weight_kg': weightKg,
    };
  }

  User copyWith({
    String? id,
    String? email,
    String? name,
    String? displayName,
    String? role,
    String? bio,
    String? userImageUrl,
    String? userImageBackurl,
    bool? isPremium,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? birthdate,
    String? gender,
    int? heightCm,
    int? weightKg,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
      bio: bio ?? this.bio,
      userImageUrl: userImageUrl ?? this.userImageUrl,
      userImageBackurl: userImageBackurl ?? this.userImageBackurl,
      isPremium: isPremium ?? this.isPremium,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      birthdate: birthdate ?? this.birthdate,
      gender: gender ?? this.gender,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
    );
  }
}

class Workout {
  final String id;
  final String title;
  final String description;
  final bool isPublic;
  final bool timerActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime addWorkoutDate;
  final String userId;
  final dynamic templateId;
  final List<Exercise> exercises;

  Workout({
    required this.id,
    required this.title,
    required this.description,
    required this.isPublic,
    required this.timerActive,
    required this.createdAt,
    required this.updatedAt,
    required this.addWorkoutDate,
    required this.userId,
    required this.templateId,
    required this.exercises,
  });

  factory Workout.fromJson(Map<String, dynamic> json) => Workout(
    id: json["id"],
    title: json["title"],
    description: json["description"],
    isPublic: json["is_public"],
    timerActive: json["timer_active"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    addWorkoutDate: DateTime.parse(json["addWorkoutDate"]),
    userId: json["user_id"],
    templateId: json["template_id"],
    exercises: List<Exercise>.from(
      json["exercises"].map((x) => Exercise.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
    "is_public": isPublic,
    "timer_active": timerActive,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "addWorkoutDate": addWorkoutDate.toIso8601String(),
    "user_id": userId,
    "template_id": templateId,
    "exercises": List<dynamic>.from(exercises.map((x) => x.toJson())),
  };
}

class Exercise {
  final String id;
  final String name;
  final String type;
  final bool timerActive;
  final DateTime createdAt;
  final List<Set> sets;

  Exercise({
    required this.id,
    required this.name,
    required this.type,
    required this.timerActive,
    required this.createdAt,
    required this.sets,
  });

  factory Exercise.fromJson(Map<String, dynamic> json) => Exercise(
    id: json["id"],
    name: json["name"],
    type: json["type"],
    timerActive: json["timer_active"],
    createdAt: DateTime.parse(json["created_at"]),
    sets: List<Set>.from(json["sets"].map((x) => Set.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "type": type,
    "timer_active": timerActive,
    "created_at": createdAt.toIso8601String(),
    "sets": List<dynamic>.from(sets.map((x) => x.toJson())),
  };
}

class Set {
  final String id;
  final int setNumber;
  final int weight;
  final int reps;
  final dynamic distanceKm;
  final String duration;
  final bool timerActive;
  final DateTime createdAt;

  Set({
    required this.id,
    required this.setNumber,
    required this.weight,
    required this.reps,
    required this.distanceKm,
    required this.duration,
    required this.timerActive,
    required this.createdAt,
  });

  factory Set.fromJson(Map<String, dynamic> json) => Set(
    id: json["id"],
    setNumber: json["set_number"],
    weight: json["weight"],
    reps: json["reps"],
    distanceKm: json["distance_km"],
    duration: json["duration"],
    timerActive: json["timer_active"],
    createdAt: DateTime.parse(json["created_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "set_number": setNumber,
    "weight": weight,
    "reps": reps,
    "distance_km": distanceKm,
    "duration": duration,
    "timer_active": timerActive,
    "created_at": createdAt.toIso8601String(),
  };
}
