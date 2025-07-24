// // intro_controller/video_player.dart
// import 'package:youtube_player_flutter/youtube_player_flutter.dart';
//
// class VideoPlayerControllerProvider {
//   static YoutubePlayerController getController(String youtubeUrl) {
//     final videoId = YoutubePlayer.convertUrlToId(youtubeUrl)!;
//     return YoutubePlayerController(
//       initialVideoId: videoId,
//       flags: const YoutubePlayerFlags(
//         autoPlay: false,
//         mute: false,
//       ),
//     );
//   }
// }