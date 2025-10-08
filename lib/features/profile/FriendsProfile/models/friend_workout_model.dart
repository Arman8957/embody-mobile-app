class FriendWorkoutResponse {
  final List<FriendWorkout> workouts;

  const FriendWorkoutResponse({required this.workouts});

  factory FriendWorkoutResponse.fromJson(Map<String, dynamic> json) {
    final workoutsJson =
        (json['data']?['workouts'] as List<dynamic>? ?? <dynamic>[]);
    return FriendWorkoutResponse(
      workouts: workoutsJson
          .whereType<Map<String, dynamic>>()
          .map(FriendWorkout.fromJson)
          .toList(),
    );
  }
}

class FriendWorkout {
  final String id;
  final String title;
  final String? description;
  final bool isPublic;
  final bool timerActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String userId;
  final FriendWorkoutUser user;
  final List<FriendExercise> exercises;
  final FriendWorkoutPost? post;

  const FriendWorkout({
    required this.id,
    required this.title,
    required this.description,
    required this.isPublic,
    required this.timerActive,
    required this.createdAt,
    required this.updatedAt,
    required this.userId,
    required this.user,
    required this.exercises,
    required this.post,
  });

  factory FriendWorkout.fromJson(Map<String, dynamic> json) {
    return FriendWorkout(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'],
      isPublic: json['is_public'] ?? false,
      timerActive: json['timer_active'] ?? false,
      createdAt: _parseDate(json['created_at']),
      updatedAt: _parseDate(json['updated_at']),
      userId: json['user_id'] ?? '',
      user: FriendWorkoutUser.fromJson(json['user'] ?? <String, dynamic>{}),
      exercises: (json['exercises'] as List<dynamic>? ?? <dynamic>[])
          .whereType<Map<String, dynamic>>()
          .map(FriendExercise.fromJson)
          .toList(),
      post: json['post'] != null
          ? FriendWorkoutPost.fromJson(
              json['post'] as Map<String, dynamic>,
            )
          : null,
    );
  }

  int get totalSets =>
      exercises.fold(0, (sum, exercise) => sum + exercise.sets.length);

  int get totalExercises => exercises.length;
}

class FriendExercise {
  final String id;
  final String name;
  final String type;
  final bool timerActive;
  final DateTime? createdAt;
  final List<FriendSet> sets;

  const FriendExercise({
    required this.id,
    required this.name,
    required this.type,
    required this.timerActive,
    required this.createdAt,
    required this.sets,
  });

  factory FriendExercise.fromJson(Map<String, dynamic> json) {
    return FriendExercise(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      type: json['type'] ?? '',
      timerActive: json['timer_active'] ?? false,
      createdAt: _parseDate(json['created_at']),
      sets: (json['sets'] as List<dynamic>? ?? <dynamic>[])
          .whereType<Map<String, dynamic>>()
          .map(FriendSet.fromJson)
          .toList(),
    );
  }
}

class FriendSet {
  final String id;
  final int setNumber;
  final int weight;
  final int reps;
  final int? distanceKm;
  final String duration;
  final DateTime? createdAt;

  const FriendSet({
    required this.id,
    required this.setNumber,
    required this.weight,
    required this.reps,
    required this.distanceKm,
    required this.duration,
    required this.createdAt,
  });

  factory FriendSet.fromJson(Map<String, dynamic> json) {
    return FriendSet(
      id: json['id'] ?? '',
      setNumber: json['set_number'] ?? 0,
      weight: json['weight'] ?? 0,
      reps: json['reps'] ?? 0,
      distanceKm: json['distance_km'],
      duration: json['duration']?.toString() ?? '0',
      createdAt: _parseDate(json['created_at']),
    );
  }
}

class FriendWorkoutUser {
  final String id;
  final String displayName;
  final String? userImageUrl;
  final bool isPremium;

  const FriendWorkoutUser({
    required this.id,
    required this.displayName,
    required this.userImageUrl,
    required this.isPremium,
  });

  factory FriendWorkoutUser.fromJson(Map<String, dynamic> json) {
    return FriendWorkoutUser(
      id: json['id'] ?? '',
      displayName: json['displayName'] ?? '',
      userImageUrl: json['userImageUrl'],
      isPremium: json['is_premium'] ?? false,
    );
  }
}

class FriendWorkoutPost {
  final String id;
  final String? imageUrl;
  final String? videoUrl;
  final String? caption;
  final DateTime? createdAt;

  const FriendWorkoutPost({
    required this.id,
    required this.imageUrl,
    required this.videoUrl,
    required this.caption,
    required this.createdAt,
  });

  factory FriendWorkoutPost.fromJson(Map<String, dynamic> json) {
    return FriendWorkoutPost(
      id: json['id'] ?? '',
      imageUrl: json['image_url'],
      videoUrl: json['video_url'],
      caption: json['caption'],
      createdAt: _parseDate(json['created_at']),
    );
  }
}

DateTime? _parseDate(dynamic value) {
  if (value == null) return null;
  if (value is DateTime) return value;
  final stringValue = value.toString();
  if (stringValue.isEmpty) return null;
  try {
    return DateTime.parse(stringValue);
  } catch (_) {
    return null;
  }
}
