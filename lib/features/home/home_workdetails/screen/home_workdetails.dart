import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/utils/constants/icon_path.dart';
import 'package:michaelcurranmc/features/home/home_workdetails/screen/workout_details_more.dart';
import 'package:michaelcurranmc/features/home/home_workdetails/widget/workout_item.dart';
import 'package:michaelcurranmc/features/home/home_workdetails/widget/social_icon.dart';
import 'package:michaelcurranmc/features/home/home_workdetails/widget/stat_block.dart';
import 'package:michaelcurranmc/features/workout/models/workout_model.dart';
import '../../home_workouts/screen/comment.dart';
import 'package:intl/intl.dart';

class HomeWorkoutDetails extends StatelessWidget {
  final Workout workout;
  final String? imageUrl;
  final String userName;
  final String? userImageUrl;
  final String createdAt;
  final int likeCount; // Added for real like count
  final int commentCount; // Added for real comment count
  final bool isLiked; // Added for like status
  final String postId; // Added for comment page navigation and like action
  final VoidCallback? onLikePressed; // Added for like action callback

  const HomeWorkoutDetails({
    super.key,
    required this.workout,
    this.imageUrl,
    required this.userName,
    this.userImageUrl,
    required this.createdAt,
    required this.likeCount,
    required this.commentCount,
    required this.isLiked,
    required this.postId,
    this.onLikePressed,
  });

  @override
  Widget build(BuildContext context) {
    // Parse and format the createdAt date
    final DateTime parsedDate = DateTime.parse(createdAt);
    final String formattedDate = DateFormat('MMM d, yyyy').format(parsedDate);

    // Calculate workout stats
    int totalExercises = workout.exercises.length;
    int totalSets = workout.exercises.fold(
      0,
      (sum, ex) => sum + ex.sets.length,
    );
    int totalReps = workout.exercises.fold(
      0,
      (sum, ex) => sum + ex.sets.fold(0, (s, set) => s + (set.reps ?? 0)),
    );
    String totalDuration = workout.exercises
        .fold(
          0,
          (sum, ex) =>
              sum +
              ex.sets.fold(0, (s, set) {
                final duration = int.tryParse(set.duration ?? '') ?? 0;
                return s + duration;
              }),
        )
        .toString();
    double totalVolume = workout.exercises.fold(
      0.0,
      (sum, ex) =>
          sum +
          ex.sets.fold(0.0, (s, set) {
            final weight = (set.weight ?? 0).toDouble();
            final reps = (set.reps ?? 0).toDouble();
            return s + (weight * reps);
          }),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Workout Detail',
          style: TextStyle(
            fontFamily: 'Manrope',
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                ),
                builder: (_) => WorkoutDetailsMore(),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: CircleAvatar(
                backgroundImage:
                    userImageUrl != null && userImageUrl!.isNotEmpty
                    ? NetworkImage(userImageUrl!)
                    : const AssetImage('assets/images/avatarimage.png')
                          as ImageProvider,
                radius: 20,
              ),
              title: Row(
                children: [
                  Text(
                    userName,
                    style: const TextStyle(
                      fontFamily: 'Manrope',
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.verified, color: Colors.blue, size: 16),
                ],
              ),
              subtitle: Text(
                formattedDate,
                style: const TextStyle(fontFamily: 'Manrope', fontSize: 12),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                workout.title ?? 'Workout',
                style: const TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 4,
              ),
              child: Text(
                workout.description ?? 'No description available',
                style: const TextStyle(
                  fontSize: 14,
                  fontFamily: 'Manrope',
                  color: Colors.black54,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  StatBlock(title: 'Exes', value: totalExercises.toString()),
                  StatBlock(title: 'Sets', value: totalSets.toString()),
                  StatBlock(title: 'Reps', value: totalReps.toString()),
                  StatBlock(title: 'Duration', value: '$totalDuration mins'),
                  StatBlock(
                    title: 'Volume',
                    value: '${(totalVolume / 1000).toStringAsFixed(2)} KG',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: imageUrl != null && imageUrl!.isNotEmpty
                    ? Image.network(
                        imageUrl!,
                        width: 395,
                        height: 240,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            Image.asset(
                              'assets/images/gymimage.png',
                              width: 395,
                              height: 240,
                              fit: BoxFit.cover,
                            ),
                      )
                    : Image.asset(
                        'assets/images/gymimage.png',
                        width: 395,
                        height: 240,
                        fit: BoxFit.cover,
                      ),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.only(left: 10.0, right: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SocialIcon(
                    iconPath: IconPath.react,
                    label: likeCount >= 1000
                        ? '${(likeCount / 1000).toStringAsFixed(1)}k'
                        : likeCount.toString(),
                    isLiked: isLiked,
                    onTap: onLikePressed,
                  ),
                  const SizedBox(width: 40),
                  SocialIcon(
                    iconPath: IconPath.comment,
                    label: commentCount.toString(),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CommentPage(postId: postId),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 40),
                  SocialIcon(
                    iconPath: IconPath.share,
                    label: '',
                    onTap: () {
                      // Implement share functionality if needed
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Share functionality not implemented'),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const Divider(thickness: 0.4, color: Colors.grey),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                workout.title ?? 'Workout',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Manrope',
                ),
              ),
            ),
            const SizedBox(height: 12),
            ...workout.exercises.map((exercise) {
              return WorkoutItem(
                title: '${exercise.sets.length} sets ${exercise.name}',
                sets: exercise.sets.map((set) {
                  return '${set.weight ?? 0}kg x ${set.reps ?? 0} reps';
                }).toList(),
              );
            }).toList(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
